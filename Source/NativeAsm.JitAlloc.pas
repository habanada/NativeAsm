{ NativeASM | Copyright (c) 2026 Selahattin Erkoc }
{ SPDX-License-Identifier: MIT }
unit NativeAsm.JitAlloc;

{$ALIGN ON}
{$MINENUMSIZE 4}
{$RTTI EXPLICIT METHODS([]) PROPERTIES([]) FIELDS([])}
{$WEAKLINKRTTI ON}

interface

uses
  Winapi.Windows,
  System.SysUtils;

const
  DefaultJitChunkSize = 65536;

type
  EJitAllocError = class(Exception);
  TJitAllocator = class;

  TJitBatch = class
  private
    FAllocator: TJitAllocator;
    FId: Integer;
    FSMC: Boolean;
    FFinished: Boolean;
    constructor Create(AAllocator: TJitAllocator; AId: Integer; ASMC: Boolean);
  public
    destructor Destroy; override;
    function Alloc(Size: Integer): Pointer;
    procedure Commit;
    procedure Cancel;
    property Allocator: TJitAllocator read FAllocator;
    property SMC: Boolean read FSMC;
  end;

  TJitAllocator = class
  private
    type
      TJitPageState = (jpsFree, jpsWritable, jpsExecutable,
        jpsExecutableWritable, jpsAbandoned);
      TJitAllocationState = (jasWritable, jasExecutable,
        jasExecutableWritable, jasAbandoned, jasMixed);
      TChunk = record
        Base: Pointer;
        Total: Integer;
        Used: Integer;
        Pages: array of TJitPageState;
      end;
      TAllocation = record
        Ptr: Pointer;
        RequestedSize: Integer;
        ReservedSize: Integer;
        ChunkIndex: Integer;
        Offset: Integer;
        BatchId: Integer;
        State: TJitAllocationState;
      end;
      TPageRun = record
        ChunkIndex: Integer;
        FirstPage: Integer;
        LastPage: Integer;
      end;
  private
    FChunks: array of TChunk;
    FCount: Integer;
    FChunkSize: Integer;
    FPageSize: Integer;
    FTotalUsed: Integer;
    FAllocations: array of TAllocation;
    FAllocationCount: Integer;
    FActiveBatchId: Integer;
    FNextBatchId: Integer;
    FCrit: TRTLCriticalSection;
    procedure AddChunk;
    function AllocInternal(Size, BatchId: Integer; ExclusivePages: Boolean): Pointer;
    procedure RollbackInstalledAllocation(AllocationIndex: Integer);
    procedure AbandonBatch(BatchId: Integer);
    function FindAllocationForRange(Ptr: Pointer; Size: Integer): Integer;
    function PagesOverlapWritableOutsideRange(ChunkIndex, FirstPage,
      LastPage: Integer; RangeStart, RangeEnd: NativeUInt): Boolean;
    procedure ProtectPageRun(ChunkIndex, FirstPage, LastPage: Integer;
      Protect: Cardinal; State: TJitPageState);
    function PageBelongsToBatch(ChunkIndex, PageIndex, BatchId: Integer): Boolean;
    procedure ProtectWritablePages(OnlyBatchId: Integer; Protect: Cardinal;
      State: TJitPageState);
    procedure RefreshAllocationStates;
    procedure CommitRange(Ptr: Pointer; Size: Integer; Protect: Cardinal;
      State: TJitPageState);
    function BeginBatchInternal(SMC: Boolean): TJitBatch;
    function AllocBatch(BatchId, Size: Integer): Pointer;
    procedure CommitBatch(BatchId: Integer; SMC: Boolean);
    procedure CancelBatch(BatchId: Integer);
    function CountPages(State: TJitPageState): Integer;
  public
    constructor Create(ChunkSize: Integer = DefaultJitChunkSize);
    destructor Destroy; override;
    function Alloc(Size: Integer): Pointer;
    function InstallCode(Code: Pointer; Size: Integer; SMC: Boolean = False): Pointer;
    procedure PatchCode(Dest, Data: Pointer; Size: Integer);
    procedure Commit(Ptr: Pointer; Size: Integer);
    procedure CommitWritableExecutable(Ptr: Pointer; Size: Integer);
    procedure CommitAll;
    function BeginBatch(SMC: Boolean = False): TJitBatch;
    function IsExecutable(Ptr: Pointer; Size: Integer): Boolean;
    function GetAllocationRegion(Ptr: Pointer; out Base: Pointer; out Size: Integer): Boolean;
    procedure AdvanceChunk;
    procedure Reset;
    function TotalAllocated: Integer;
    function TotalUsed: Integer;
    function ChunkCount: Integer; inline;
    function WritablePageCount: Integer;
    function ExecutablePageCount: Integer;
    function ExecutableWritablePageCount: Integer;
    function AbandonedPageCount: Integer;
    property ChunkSize: Integer read FChunkSize;
    property PageSize: Integer read FPageSize;
  end;

implementation

const
  AllocAlignment = 16;

function AlignUpInt(V, Align: Integer): Integer; inline;
var
  R: Int64;
begin
  R := (Int64(V) + Int64(Align) - 1) and not Int64(Align - 1);
  if (R < 0) or (R > MaxInt) then
    raise EJitAllocError.Create('TJitAllocator: alignment overflow');
  Result := Integer(R);
end;

function CheckedRangeEnd(Start: NativeUInt; Size: Integer): NativeUInt; inline;
begin
  Result := Start + NativeUInt(Size);
  if Result < Start then
    raise EJitAllocError.Create('TJitAllocator: pointer range overflow');
end;

constructor TJitBatch.Create(AAllocator: TJitAllocator; AId: Integer; ASMC: Boolean);
begin
  inherited Create;
  FAllocator := AAllocator;
  FId := AId;
  FSMC := ASMC;
  FFinished := False;
end;

destructor TJitBatch.Destroy;
begin
  if not FFinished then
    Cancel;
  inherited;
end;

function TJitBatch.Alloc(Size: Integer): Pointer;
begin
  if FFinished or (FAllocator = nil) then
    raise EJitAllocError.Create('TJitBatch.Alloc: batch is no longer active');
  Result := FAllocator.AllocBatch(FId, Size);
end;

procedure TJitBatch.Commit;
begin
  if FFinished or (FAllocator = nil) then
    raise EJitAllocError.Create('TJitBatch.Commit: batch is no longer active');
  FAllocator.CommitBatch(FId, FSMC);
  FFinished := True;
end;

procedure TJitBatch.Cancel;
begin
  if FFinished then
    Exit;
  if FAllocator <> nil then
    FAllocator.CancelBatch(FId);
  FFinished := True;
end;

constructor TJitAllocator.Create(ChunkSize: Integer);
var
  Info: TSystemInfo;
begin
  inherited Create;
  GetSystemInfo(Info);
  FPageSize := Integer(Info.dwPageSize);
  if FPageSize <= 0 then
    FPageSize := 4096;
  if ChunkSize < FPageSize then
    ChunkSize := FPageSize;
  ChunkSize := AlignUpInt(ChunkSize, FPageSize);
  FChunkSize := ChunkSize;
  FCount := 0;
  FTotalUsed := 0;
  FAllocationCount := 0;
  FActiveBatchId := 0;
  FNextBatchId := 1;
  SetLength(FChunks, 0);
  SetLength(FAllocations, 0);
  InitializeCriticalSection(FCrit);
end;

destructor TJitAllocator.Destroy;
begin
  Reset;
  DeleteCriticalSection(FCrit);
  inherited;
end;

procedure TJitAllocator.AddChunk;
var
  P: Pointer;
  N: Integer;
begin
  P := VirtualAlloc(nil, FChunkSize, MEM_COMMIT or MEM_RESERVE, PAGE_READWRITE);
  if P = nil then
    RaiseLastOSError;
  if FCount >= Length(FChunks) then
    SetLength(FChunks, FCount + 8);
  FChunks[FCount].Base := P;
  FChunks[FCount].Total := FChunkSize;
  FChunks[FCount].Used := 0;
  N := FChunkSize div FPageSize;
  SetLength(FChunks[FCount].Pages, N);
  Inc(FCount);
end;

function TJitAllocator.AllocInternal(Size, BatchId: Integer; ExclusivePages: Boolean): Pointer;
var
  Aligned, StartPos, EndPos, FirstPage, LastPage, P, BadPage: Integer;
  C: ^TChunk;
  A: ^TAllocation;
begin
  if Size <= 0 then
    raise EJitAllocError.Create('TJitAllocator.Alloc: size must be positive');
  Aligned := AlignUpInt(Size, AllocAlignment);
  if Aligned > FChunkSize then
    raise EJitAllocError.CreateFmt(
      'TJitAllocator.Alloc: requested %d bytes exceeds chunk size %d',
      [Size, FChunkSize]);

  while True do
  begin
    if FCount = 0 then
      AddChunk;
    C := @FChunks[FCount - 1];
    StartPos := AlignUpInt(C^.Used, AllocAlignment);

    while (StartPos <= C^.Total) and (Aligned <= C^.Total - StartPos) do
    begin
      FirstPage := StartPos div FPageSize;
      LastPage := (StartPos + Aligned - 1) div FPageSize;
      BadPage := -1;
      for P := FirstPage to LastPage do
        if (ExclusivePages and (C^.Pages[P] <> jpsFree)) or
           ((not ExclusivePages) and
            (C^.Pages[P] in [jpsExecutable, jpsExecutableWritable, jpsAbandoned])) then
        begin
          BadPage := P;
          Break;
        end;
      if BadPage < 0 then
        Break;
      StartPos := AlignUpInt((BadPage + 1) * FPageSize, AllocAlignment);
    end;

    if (StartPos <= C^.Total) and (Aligned <= C^.Total - StartPos) then
      Break;
    AddChunk;
  end;

  EndPos := StartPos + Aligned;
  FirstPage := StartPos div FPageSize;
  LastPage := (EndPos - 1) div FPageSize;
  for P := FirstPage to LastPage do
    if C^.Pages[P] = jpsFree then
      C^.Pages[P] := jpsWritable;
  if EndPos > C^.Used then
    C^.Used := EndPos;

  if FAllocationCount >= Length(FAllocations) then
    SetLength(FAllocations, FAllocationCount + 32);
  A := @FAllocations[FAllocationCount];
  A^.Ptr := Pointer(NativeUInt(C^.Base) + NativeUInt(StartPos));
  A^.RequestedSize := Size;
  A^.ReservedSize := Aligned;
  A^.ChunkIndex := FCount - 1;
  A^.Offset := StartPos;
  A^.BatchId := BatchId;
  A^.State := jasWritable;
  Inc(FAllocationCount);
  Inc(FTotalUsed, Aligned);
  Result := A^.Ptr;
end;

function TJitAllocator.Alloc(Size: Integer): Pointer;
begin
  EnterCriticalSection(FCrit);
  try
    if FActiveBatchId <> 0 then
      raise EJitAllocError.Create(
        'TJitAllocator.Alloc: an explicit batch is active; allocate through TJitBatch');
    Result := AllocInternal(Size, 0, False);
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

procedure TJitAllocator.RollbackInstalledAllocation(AllocationIndex: Integer);
var
  A: TAllocation;
  C, P, FirstPage, LastPage, I, NewUsed: Integer;
  CanReclaim: Boolean;
begin
  if (AllocationIndex < 0) or (AllocationIndex >= FAllocationCount) then
    Exit;
  A := FAllocations[AllocationIndex];
  C := A.ChunkIndex;
  FirstPage := A.Offset div FPageSize;
  LastPage := (A.Offset + A.ReservedSize - 1) div FPageSize;
  CanReclaim := AllocationIndex = FAllocationCount - 1;
  for P := FirstPage to LastPage do
    if FChunks[C].Pages[P] <> jpsWritable then
      CanReclaim := False;
  if not CanReclaim then
  begin
    for P := FirstPage to LastPage do
      FChunks[C].Pages[P] := jpsAbandoned;
    FAllocations[AllocationIndex].State := jasAbandoned;
    Exit;
  end;
  FillChar(A.Ptr^, A.ReservedSize, 0);
  for P := FirstPage to LastPage do
    FChunks[C].Pages[P] := jpsFree;
  Dec(FTotalUsed, A.ReservedSize);
  Dec(FAllocationCount);
  FillChar(FAllocations[FAllocationCount], SizeOf(TAllocation), 0);
  NewUsed := 0;
  for I := 0 to FAllocationCount - 1 do
    if FAllocations[I].ChunkIndex = C then
      if FAllocations[I].Offset + FAllocations[I].ReservedSize > NewUsed then
        NewUsed := FAllocations[I].Offset + FAllocations[I].ReservedSize;
  FChunks[C].Used := NewUsed;
end;

function TJitAllocator.InstallCode(Code: Pointer; Size: Integer;
  SMC: Boolean): Pointer;
var
  AllocationIndex: Integer;
  Protect: Cardinal;
  State: TJitPageState;
begin
  if Size <= 0 then
    raise EJitAllocError.Create('TJitAllocator.InstallCode: size must be positive');
  if Code = nil then
    raise EJitAllocError.Create('TJitAllocator.InstallCode: code pointer is nil');
  EnterCriticalSection(FCrit);
  try
    if FActiveBatchId <> 0 then
      raise EJitAllocError.Create(
        'TJitAllocator.InstallCode: an explicit batch is active');
    Result := AllocInternal(Size, 0, True);
    AllocationIndex := FAllocationCount - 1;
    try
      Move(Code^, Result^, Size);
      if SMC then
      begin
        Protect := PAGE_EXECUTE_READWRITE;
        State := jpsExecutableWritable;
      end
      else
      begin
        Protect := PAGE_EXECUTE_READ;
        State := jpsExecutable;
      end;
      CommitRange(Result, Size, Protect, State);
    except
      RollbackInstalledAllocation(AllocationIndex);
      Result := nil;
      raise;
    end;
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

procedure TJitAllocator.PatchCode(Dest, Data: Pointer; Size: Integer);
var
  AIdx, ChunkIdx, FirstPage, LastPage, P: Integer;
  S, E: NativeUInt;
  OriginalState: TJitPageState;
  OldData: TBytes;
  FlushError: Cardinal;
  CanRestore: Boolean;
begin
  if Size <= 0 then
    raise EJitAllocError.Create('TJitAllocator.PatchCode: size must be positive');
  if (Dest = nil) or (Data = nil) then
    raise EJitAllocError.Create('TJitAllocator.PatchCode: pointer is nil');
  EnterCriticalSection(FCrit);
  try
    AIdx := FindAllocationForRange(Dest, Size);
    if AIdx < 0 then
      raise EJitAllocError.Create(
        'TJitAllocator.PatchCode: range is not contained in a live allocation');
    ChunkIdx := FAllocations[AIdx].ChunkIndex;
    S := NativeUInt(Dest);
    E := CheckedRangeEnd(S, Size);
    FirstPage := Integer((S - NativeUInt(FChunks[ChunkIdx].Base)) div NativeUInt(FPageSize));
    LastPage := Integer((E - 1 - NativeUInt(FChunks[ChunkIdx].Base)) div NativeUInt(FPageSize));
    OriginalState := FChunks[ChunkIdx].Pages[FirstPage];
    if not (OriginalState in [jpsExecutable, jpsExecutableWritable]) then
      raise EJitAllocError.Create('TJitAllocator.PatchCode: target is not executable');
    for P := FirstPage to LastPage do
      if FChunks[ChunkIdx].Pages[P] <> OriginalState then
        raise EJitAllocError.Create('TJitAllocator.PatchCode: mixed page protections are not supported');
    SetLength(OldData, Size);
    Move(Dest^, OldData[0], Size);
    if OriginalState = jpsExecutableWritable then
    begin
      Move(Data^, Dest^, Size);
      if not FlushInstructionCache(GetCurrentProcess, Dest, Size) then
      begin
        FlushError := GetLastError;
        Move(OldData[0], Dest^, Size);
        if not FlushInstructionCache(GetCurrentProcess, Dest, Size) then
        begin
          for P := FirstPage to LastPage do
            FChunks[ChunkIdx].Pages[P] := jpsAbandoned;
          RefreshAllocationStates;
        end;
        if FlushError <> 0 then
        begin
          SetLastError(FlushError);
          RaiseLastOSError;
        end;
        raise EJitAllocError.Create('TJitAllocator.PatchCode: FlushInstructionCache failed');
      end;
      Exit;
    end;

    ProtectPageRun(ChunkIdx, FirstPage, LastPage, PAGE_READWRITE, jpsWritable);
    RefreshAllocationStates;
    Move(Data^, Dest^, Size);
    try
      ProtectPageRun(ChunkIdx, FirstPage, LastPage, PAGE_EXECUTE_READ, jpsExecutable);
    except
      CanRestore := True;
      for P := FirstPage to LastPage do
        if FChunks[ChunkIdx].Pages[P] <> jpsWritable then
          CanRestore := False;
      if CanRestore then
      begin
        Move(OldData[0], Dest^, Size);
        try
          ProtectPageRun(ChunkIdx, FirstPage, LastPage,
            PAGE_EXECUTE_READ, jpsExecutable);
        except
          for P := FirstPage to LastPage do
            if FChunks[ChunkIdx].Pages[P] = jpsWritable then
              FChunks[ChunkIdx].Pages[P] := jpsAbandoned;
        end;
      end;
      RefreshAllocationStates;
      raise;
    end;
    RefreshAllocationStates;
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

procedure TJitAllocator.AbandonBatch(BatchId: Integer);
var
  I, P, FirstPage, LastPage, C: Integer;
begin
  for I := 0 to FAllocationCount - 1 do
    if FAllocations[I].BatchId = BatchId then
    begin
      C := FAllocations[I].ChunkIndex;
      FirstPage := FAllocations[I].Offset div FPageSize;
      LastPage := (FAllocations[I].Offset + FAllocations[I].ReservedSize - 1) div FPageSize;
      for P := FirstPage to LastPage do
        FChunks[C].Pages[P] := jpsAbandoned;
      FAllocations[I].State := jasAbandoned;
    end;
end;

function TJitAllocator.FindAllocationForRange(Ptr: Pointer; Size: Integer): Integer;
var
  I: Integer;
  S, E, AS_, AE: NativeUInt;
begin
  Result := -1;
  if (Ptr = nil) or (Size <= 0) then
    Exit;
  S := NativeUInt(Ptr);
  E := CheckedRangeEnd(S, Size);
  for I := 0 to FAllocationCount - 1 do
  begin
    if FAllocations[I].State = jasAbandoned then
      Continue;
    AS_ := NativeUInt(FAllocations[I].Ptr);
    AE := CheckedRangeEnd(AS_, FAllocations[I].RequestedSize);
    if (S >= AS_) and (E <= AE) then
      Exit(I);
  end;
end;

function TJitAllocator.PagesOverlapWritableOutsideRange(ChunkIndex, FirstPage,
  LastPage: Integer; RangeStart, RangeEnd: NativeUInt): Boolean;
var
  I, AFirst, ALast: Integer;
  AS_, AE: NativeUInt;
begin
  Result := False;
  for I := 0 to FAllocationCount - 1 do
  begin
    if FAllocations[I].ChunkIndex <> ChunkIndex then
      Continue;
    if not (FAllocations[I].State in [jasWritable, jasMixed]) then
      Continue;
    AFirst := FAllocations[I].Offset div FPageSize;
    ALast := (FAllocations[I].Offset + FAllocations[I].ReservedSize - 1) div FPageSize;
    if (ALast < FirstPage) or (AFirst > LastPage) then
      Continue;
    AS_ := NativeUInt(FAllocations[I].Ptr);
    AE := CheckedRangeEnd(AS_, FAllocations[I].RequestedSize);
    if (AS_ < RangeStart) or (AE > RangeEnd) then
      Exit(True);
  end;
end;

procedure TJitAllocator.ProtectPageRun(ChunkIndex, FirstPage, LastPage: Integer;
  Protect: Cardinal; State: TJitPageState);
var
  Base: Pointer;
  Size: NativeUInt;
  OldProtect, DummyProtect: Cardinal;
  FlushError, RollbackError: Cardinal;
  P: Integer;
begin
  if FirstPage > LastPage then
    Exit;
  Base := Pointer(NativeUInt(FChunks[ChunkIndex].Base) +
    NativeUInt(FirstPage * FPageSize));
  Size := NativeUInt((LastPage - FirstPage + 1) * FPageSize);
  if not VirtualProtect(Base, Size, Protect, OldProtect) then
    RaiseLastOSError;
  if Protect in [PAGE_EXECUTE, PAGE_EXECUTE_READ, PAGE_EXECUTE_READWRITE,
    PAGE_EXECUTE_WRITECOPY] then
    if not FlushInstructionCache(GetCurrentProcess, Base, Size) then
    begin
      FlushError := GetLastError;
      if not VirtualProtect(Base, Size, OldProtect, DummyProtect) then
      begin
        RollbackError := GetLastError;
        for P := FirstPage to LastPage do
          FChunks[ChunkIndex].Pages[P] := jpsAbandoned;
        raise EJitAllocError.CreateFmt(
          'TJitAllocator: FlushInstructionCache failed (%d) and protection rollback failed (%d)',
          [FlushError, RollbackError]);
      end;
      if FlushError <> 0 then
      begin
        SetLastError(FlushError);
        RaiseLastOSError;
      end;
      raise EJitAllocError.Create('TJitAllocator: FlushInstructionCache failed');
    end;
  for P := FirstPage to LastPage do
    FChunks[ChunkIndex].Pages[P] := State;
end;

procedure TJitAllocator.RefreshAllocationStates;
var
  I, P, FirstPage, LastPage: Integer;
  HasW, HasX, HasWX, HasAbandoned: Boolean;
begin
  for I := 0 to FAllocationCount - 1 do
  begin
    if FAllocations[I].State = jasAbandoned then
      Continue;
    FirstPage := FAllocations[I].Offset div FPageSize;
    LastPage := (FAllocations[I].Offset + FAllocations[I].ReservedSize - 1) div FPageSize;
    HasW := False;
    HasX := False;
    HasWX := False;
    HasAbandoned := False;
    for P := FirstPage to LastPage do
      case FChunks[FAllocations[I].ChunkIndex].Pages[P] of
        jpsWritable: HasW := True;
        jpsExecutable: HasX := True;
        jpsExecutableWritable: HasWX := True;
        jpsAbandoned: HasAbandoned := True;
      end;
    if HasAbandoned then
      FAllocations[I].State := jasAbandoned
    else if HasW and (HasX or HasWX) then
      FAllocations[I].State := jasMixed
    else if HasW then
      FAllocations[I].State := jasWritable
    else if HasWX and not HasX then
      FAllocations[I].State := jasExecutableWritable
    else if HasX and not HasWX then
      FAllocations[I].State := jasExecutable
    else if HasX or HasWX then
      FAllocations[I].State := jasMixed;
  end;
end;

procedure TJitAllocator.CommitRange(Ptr: Pointer; Size: Integer;
  Protect: Cardinal; State: TJitPageState);
var
  AIdx, ChunkIdx, FirstPage, LastPage: Integer;
  S, E: NativeUInt;
begin
  if (Ptr = nil) or (Size <= 0) then
    Exit;
  AIdx := FindAllocationForRange(Ptr, Size);
  if AIdx < 0 then
    raise EJitAllocError.Create(
      'TJitAllocator.Commit: range is not contained in a live Alloc() result');
  ChunkIdx := FAllocations[AIdx].ChunkIndex;
  S := NativeUInt(Ptr);
  E := CheckedRangeEnd(S, Size);
  FirstPage := Integer((S - NativeUInt(FChunks[ChunkIdx].Base)) div NativeUInt(FPageSize));
  LastPage := Integer((E - 1 - NativeUInt(FChunks[ChunkIdx].Base)) div NativeUInt(FPageSize));
  if PagesOverlapWritableOutsideRange(ChunkIdx, FirstPage, LastPage, S, E) then
    raise EJitAllocError.Create(
      'TJitAllocator.Commit: page also contains writable bytes from another allocation; use CommitAll or an explicit batch');
  try
    ProtectPageRun(ChunkIdx, FirstPage, LastPage, Protect, State);
  finally
    RefreshAllocationStates;
  end;
end;

procedure TJitAllocator.Commit(Ptr: Pointer; Size: Integer);
begin
  EnterCriticalSection(FCrit);
  try
    if FActiveBatchId <> 0 then
      raise EJitAllocError.Create(
        'TJitAllocator.Commit: an explicit batch is active; commit the batch instead');
    CommitRange(Ptr, Size, PAGE_EXECUTE_READ, jpsExecutable);
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

procedure TJitAllocator.CommitWritableExecutable(Ptr: Pointer; Size: Integer);
begin
  EnterCriticalSection(FCrit);
  try
    if FActiveBatchId <> 0 then
      raise EJitAllocError.Create(
        'TJitAllocator.CommitWritableExecutable: an explicit batch is active');
    CommitRange(Ptr, Size, PAGE_EXECUTE_READWRITE, jpsExecutableWritable);
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

function TJitAllocator.PageBelongsToBatch(ChunkIndex, PageIndex,
  BatchId: Integer): Boolean;
var
  I, FirstPage, LastPage: Integer;
begin
  Result := False;
  for I := 0 to FAllocationCount - 1 do
  begin
    if (FAllocations[I].BatchId <> BatchId) or
       (FAllocations[I].ChunkIndex <> ChunkIndex) or
       not (FAllocations[I].State in [jasWritable, jasMixed]) then
      Continue;
    FirstPage := FAllocations[I].Offset div FPageSize;
    LastPage := (FAllocations[I].Offset + FAllocations[I].ReservedSize - 1) div FPageSize;
    if (PageIndex >= FirstPage) and (PageIndex <= LastPage) then
      Exit(True);
  end;
end;

procedure TJitAllocator.ProtectWritablePages(OnlyBatchId: Integer;
  Protect: Cardinal; State: TJitPageState);
var
  Runs: array of TPageRun;
  C, P, RunStart, RunEnd, I, R, Applied: Integer;
begin
  SetLength(Runs, 0);
  for C := 0 to FCount - 1 do
  begin
    P := 0;
    while P < Length(FChunks[C].Pages) do
    begin
      if (FChunks[C].Pages[P] <> jpsWritable) or
         ((OnlyBatchId <> 0) and not PageBelongsToBatch(C, P, OnlyBatchId)) then
      begin
        Inc(P);
        Continue;
      end;
      RunStart := P;
      RunEnd := P;
      while (RunEnd + 1 < Length(FChunks[C].Pages)) and
            (FChunks[C].Pages[RunEnd + 1] = jpsWritable) and
            ((OnlyBatchId = 0) or PageBelongsToBatch(C, RunEnd + 1, OnlyBatchId)) do
        Inc(RunEnd);
      I := Length(Runs);
      SetLength(Runs, I + 1);
      Runs[I].ChunkIndex := C;
      Runs[I].FirstPage := RunStart;
      Runs[I].LastPage := RunEnd;
      P := RunEnd + 1;
    end;
  end;

  Applied := 0;
  try
    try
      for I := 0 to High(Runs) do
      begin
        ProtectPageRun(Runs[I].ChunkIndex, Runs[I].FirstPage,
          Runs[I].LastPage, Protect, State);
        Inc(Applied);
      end;
    except
      for I := Applied - 1 downto 0 do
        try
          ProtectPageRun(Runs[I].ChunkIndex, Runs[I].FirstPage,
            Runs[I].LastPage, PAGE_READWRITE, jpsWritable);
        except
          for R := Runs[I].FirstPage to Runs[I].LastPage do
            FChunks[Runs[I].ChunkIndex].Pages[R] := jpsAbandoned;
        end;
      raise;
    end;
  finally
    RefreshAllocationStates;
  end;
end;

procedure TJitAllocator.CommitAll;
begin
  EnterCriticalSection(FCrit);
  try
    if FActiveBatchId <> 0 then
      raise EJitAllocError.Create(
        'TJitAllocator.CommitAll: an explicit batch is active; commit the batch instead');
    ProtectWritablePages(0, PAGE_EXECUTE_READ, jpsExecutable);
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

function TJitAllocator.BeginBatchInternal(SMC: Boolean): TJitBatch;
var
  I: Integer;
begin
  if FActiveBatchId <> 0 then
    raise EJitAllocError.Create('TJitAllocator.BeginBatch: another batch is active');
  for I := 0 to FAllocationCount - 1 do
    if FAllocations[I].State in [jasWritable, jasMixed] then
      raise EJitAllocError.Create(
        'TJitAllocator.BeginBatch: uncommitted allocations exist; call Commit/CommitAll first');
  FActiveBatchId := FNextBatchId;
  Inc(FNextBatchId);
  if FNextBatchId <= 0 then
    FNextBatchId := 1;
  Result := TJitBatch.Create(Self, FActiveBatchId, SMC);
end;

function TJitAllocator.BeginBatch(SMC: Boolean): TJitBatch;
begin
  EnterCriticalSection(FCrit);
  try
    Result := BeginBatchInternal(SMC);
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

function TJitAllocator.AllocBatch(BatchId, Size: Integer): Pointer;
begin
  EnterCriticalSection(FCrit);
  try
    if (BatchId = 0) or (BatchId <> FActiveBatchId) then
      raise EJitAllocError.Create('TJitBatch.Alloc: batch is not active');
    Result := AllocInternal(Size, BatchId, False);
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

procedure TJitAllocator.CommitBatch(BatchId: Integer; SMC: Boolean);
var
  Protect: Cardinal;
  State: TJitPageState;
  I: Integer;
begin
  EnterCriticalSection(FCrit);
  try
    if (BatchId = 0) or (BatchId <> FActiveBatchId) then
      raise EJitAllocError.Create('TJitBatch.Commit: batch is not active');
    if SMC then
    begin
      Protect := PAGE_EXECUTE_READWRITE;
      State := jpsExecutableWritable;
    end
    else
    begin
      Protect := PAGE_EXECUTE_READ;
      State := jpsExecutable;
    end;
    try
      ProtectWritablePages(BatchId, Protect, State);
      FActiveBatchId := 0;
    except
      for I := 0 to FAllocationCount - 1 do
        if (FAllocations[I].BatchId = BatchId) and
           (FAllocations[I].State = jasAbandoned) then
        begin
          AbandonBatch(BatchId);
          FActiveBatchId := 0;
          Break;
        end;
      raise;
    end;
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

procedure TJitAllocator.CancelBatch(BatchId: Integer);
var
  I, P, FirstPage, LastPage, C: Integer;
begin
  EnterCriticalSection(FCrit);
  try
    if (BatchId = 0) or (BatchId <> FActiveBatchId) then
      Exit;
    for I := 0 to FAllocationCount - 1 do
      if (FAllocations[I].BatchId = BatchId) and
         (FAllocations[I].State in [jasWritable, jasMixed]) then
      begin
        C := FAllocations[I].ChunkIndex;
        FirstPage := FAllocations[I].Offset div FPageSize;
        LastPage := (FAllocations[I].Offset + FAllocations[I].ReservedSize - 1) div FPageSize;
        for P := FirstPage to LastPage do
          if FChunks[C].Pages[P] = jpsWritable then
            FChunks[C].Pages[P] := jpsAbandoned;
        FAllocations[I].State := jasAbandoned;
      end;
    FActiveBatchId := 0;
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

function TJitAllocator.IsExecutable(Ptr: Pointer; Size: Integer): Boolean;
var
  AIdx, ChunkIdx, FirstPage, LastPage, P: Integer;
  S, E: NativeUInt;
begin
  Result := False;
  if (Ptr = nil) or (Size <= 0) then
    Exit;
  EnterCriticalSection(FCrit);
  try
    AIdx := FindAllocationForRange(Ptr, Size);
    if AIdx < 0 then
      Exit;
    ChunkIdx := FAllocations[AIdx].ChunkIndex;
    S := NativeUInt(Ptr);
    E := CheckedRangeEnd(S, Size);
    FirstPage := Integer((S - NativeUInt(FChunks[ChunkIdx].Base)) div NativeUInt(FPageSize));
    LastPage := Integer((E - 1 - NativeUInt(FChunks[ChunkIdx].Base)) div NativeUInt(FPageSize));
    for P := FirstPage to LastPage do
      if not (FChunks[ChunkIdx].Pages[P] in [jpsExecutable, jpsExecutableWritable]) then
        Exit;
    Result := True;
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

function TJitAllocator.GetAllocationRegion(Ptr: Pointer; out Base: Pointer; out Size: Integer): Boolean;
var
  AIdx, ChunkIdx: Integer;
begin
  Base := nil;
  Size := 0;
  Result := False;
  if Ptr = nil then Exit;
  EnterCriticalSection(FCrit);
  try
    AIdx := FindAllocationForRange(Ptr, 1);
    if AIdx < 0 then Exit;
    ChunkIdx := FAllocations[AIdx].ChunkIndex;
    Base := FChunks[ChunkIdx].Base;
    Size := FChunks[ChunkIdx].Total;
    Result := (Base <> nil) and (Size > 0);
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

procedure TJitAllocator.AdvanceChunk;
begin
  EnterCriticalSection(FCrit);
  try
    if FActiveBatchId <> 0 then raise EJitAllocError.Create('TJitAllocator.AdvanceChunk: an explicit batch is active');
    AddChunk;
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

procedure TJitAllocator.Reset;
var
  I: Integer;
begin
  EnterCriticalSection(FCrit);
  try
    for I := 0 to FCount - 1 do
      if FChunks[I].Base <> nil then
      begin
        VirtualFree(FChunks[I].Base, 0, MEM_RELEASE);
        FChunks[I].Base := nil;
        SetLength(FChunks[I].Pages, 0);
      end;
    FCount := 0;
    FTotalUsed := 0;
    FAllocationCount := 0;
    FActiveBatchId := 0;
    SetLength(FChunks, 0);
    SetLength(FAllocations, 0);
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

function TJitAllocator.TotalAllocated: Integer;
var
  I: Integer;
begin
  Result := 0;
  EnterCriticalSection(FCrit);
  try
    for I := 0 to FCount - 1 do
      Inc(Result, FChunks[I].Total);
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

function TJitAllocator.TotalUsed: Integer;
begin
  EnterCriticalSection(FCrit);
  try
    Result := FTotalUsed;
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

function TJitAllocator.ChunkCount: Integer;
begin
  EnterCriticalSection(FCrit);
  try
    Result := FCount;
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

function TJitAllocator.CountPages(State: TJitPageState): Integer;
var
  C, P: Integer;
begin
  Result := 0;
  for C := 0 to FCount - 1 do
    for P := 0 to High(FChunks[C].Pages) do
      if FChunks[C].Pages[P] = State then
        Inc(Result);
end;

function TJitAllocator.WritablePageCount: Integer;
begin
  EnterCriticalSection(FCrit);
  try
    Result := CountPages(jpsWritable);
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

function TJitAllocator.ExecutablePageCount: Integer;
begin
  EnterCriticalSection(FCrit);
  try
    Result := CountPages(jpsExecutable);
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

function TJitAllocator.ExecutableWritablePageCount: Integer;
begin
  EnterCriticalSection(FCrit);
  try
    Result := CountPages(jpsExecutableWritable);
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

function TJitAllocator.AbandonedPageCount: Integer;
begin
  EnterCriticalSection(FCrit);
  try
    Result := CountPages(jpsAbandoned);
  finally
    LeaveCriticalSection(FCrit);
  end;
end;

end.
