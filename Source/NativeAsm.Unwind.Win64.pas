unit NativeAsm.Unwind.Win64;

{$ALIGN ON}
{$MINENUMSIZE 4}
{$RTTI EXPLICIT METHODS([]) PROPERTIES([]) FIELDS([])}
{$WEAKLINKRTTI ON}

interface

uses
  System.SysUtils,
  NativeAsm.Types;

type
  EWin64UnwindError = class(Exception);

  TWin64RuntimeFunction = packed record
    BeginAddress: Cardinal;
    EndAddress: Cardinal;
    UnwindData: Cardinal;
  end;
  PWin64RuntimeFunction = ^TWin64RuntimeFunction;
  TWin64RuntimeFunctionArray = array of TWin64RuntimeFunction;

  TWin64UnwindFunction = class
  private
    type
      TOpKind = (uokPushNonVol, uokAllocStack, uokSetFrame, uokSaveNonVol, uokSaveXmm128);
      TOp = record
        Kind: TOpKind;
        CodeOffset: Byte;
        Reg: Integer;
        Value: Cardinal;
      end;
  private
    FBeginOffset: Cardinal;
    FEndOffset: Cardinal;
    FPrologSize: Integer;
    FFrameRegister: Integer;
    FFrameOffset: Integer;
    FLanguageHandler: Pointer;
    FHandlerData: TBytes;
    FHandlerFlags: Byte;
    FChainTarget: TWin64UnwindFunction;
    FOps: array of TOp;
    FOpCount: Integer;
    procedure AddOp(Kind: TOpKind; CodeOffset, Reg: Integer; Value: Cardinal);
    procedure Validate;
    function SlotCount: Integer;
    function BuildUnwindInfo(HandlerRva: Cardinal; ChainEntry: PWin64RuntimeFunction): TBytes;
    function SetLanguageHandler(Handler: Pointer; const HandlerData: TBytes; Flags: Byte): TWin64UnwindFunction;
  public
    constructor Create(BeginOffset: Cardinal);
    function EndFunction(EndOffset: Cardinal): TWin64UnwindFunction;
    function EndProlog(PrologSize: Integer): TWin64UnwindFunction;
    function PushNonVol(CodeOffset: Integer; Reg: TRegID): TWin64UnwindFunction;
    function AllocStack(CodeOffset: Integer; Size: Cardinal): TWin64UnwindFunction;
    function SetFrame(CodeOffset: Integer; Reg: TRegID; Offset: Integer): TWin64UnwindFunction;
    function SaveNonVol(CodeOffset: Integer; Reg: TRegID; StackOffset: Cardinal): TWin64UnwindFunction;
    function SaveXmm128(CodeOffset, XmmIndex: Integer; StackOffset: Cardinal): TWin64UnwindFunction;
    function ExceptionHandler(Handler: Pointer; const HandlerData: TBytes): TWin64UnwindFunction;
    function UnwindHandler(Handler: Pointer; const HandlerData: TBytes): TWin64UnwindFunction;
    function ExceptionAndUnwindHandler(Handler: Pointer; const HandlerData: TBytes): TWin64UnwindFunction;
    function ChainTo(Parent: TWin64UnwindFunction): TWin64UnwindFunction;
    property BeginOffset: Cardinal read FBeginOffset;
    property EndOffset: Cardinal read FEndOffset;
    property PrologSize: Integer read FPrologSize;
  end;

  TWin64UnwindPlan = class
  private
    FFunctions: array of TWin64UnwindFunction;
    FCount: Integer;
  public
    destructor Destroy; override;
    function AddFunction(BeginOffset: Cardinal): TWin64UnwindFunction;
    procedure Build(CodeSize: Integer; MetadataRva: Cardinal; out Metadata: TBytes; out RuntimeFunctions: TWin64RuntimeFunctionArray);
    procedure BuildAt(CodeSize: Integer; ImageRva, MetadataRva: Cardinal; out Metadata: TBytes; out RuntimeFunctions: TWin64RuntimeFunctionArray);
    property Count: Integer read FCount;
  end;

  TWin64UnwindRegistration = class
  private
    FEntries: TWin64RuntimeFunctionArray;
    FBaseAddress: UInt64;
    FRegistered: Boolean;
  public
    constructor Create(BaseAddress: Pointer; const Entries: TWin64RuntimeFunctionArray);
    destructor Destroy; override;
    function Unregister: Boolean;
    property BaseAddress: UInt64 read FBaseAddress;
    property Registered: Boolean read FRegistered;
  end;

  TWin64GrowableUnwindRegistration = class
  private
    FEntries: TWin64RuntimeFunctionArray;
    FEntryCount: Cardinal;
    FMaximumEntryCount: Cardinal;
    FRangeBase: UInt64;
    FRangeEnd: UInt64;
    FDynamicTable: Pointer;
    FRegistered: Boolean;
  public
    constructor Create(RangeBase: Pointer; RangeSize: NativeUInt; MaximumEntryCount: Cardinal);
    destructor Destroy; override;
    function CanAdd(EntryCount: Cardinal): Boolean;
    procedure AddEntries(const Entries: TWin64RuntimeFunctionArray);
    procedure Unregister;
    property EntryCount: Cardinal read FEntryCount;
    property MaximumEntryCount: Cardinal read FMaximumEntryCount;
    property RangeBase: UInt64 read FRangeBase;
    property RangeEnd: UInt64 read FRangeEnd;
    property Registered: Boolean read FRegistered;
  end;

implementation

{$IFNDEF FPC}
uses
  Winapi.Windows;
{$ENDIF}

const
  UWOP_PUSH_NONVOL = 0;
  UWOP_ALLOC_LARGE = 1;
  UWOP_ALLOC_SMALL = 2;
  UWOP_SET_FPREG = 3;
  UWOP_SAVE_NONVOL = 4;
  UWOP_SAVE_NONVOL_FAR = 5;
  UWOP_SAVE_XMM128 = 8;
  UWOP_SAVE_XMM128_FAR = 9;
  UNW_FLAG_EHANDLER = 1;
  UNW_FLAG_UHANDLER = 2;
  UNW_FLAG_CHAININFO = 4;
  HandlerThunkSize = 12;
  HandlerThunkAlignment = 16;

{$IFDEF FPC}
function NativeAsmRtlAddFunctionTable(FunctionTable: PWin64RuntimeFunction; EntryCount: Cardinal; BaseAddress: UInt64): Byte;
begin
  Result := Byte((FunctionTable <> nil) and (EntryCount <> 0) and (BaseAddress <> 0));
end;

function NativeAsmRtlDeleteFunctionTable(FunctionTable: PWin64RuntimeFunction): Byte;
begin
  Result := Byte(FunctionTable <> nil);
end;

function NativeAsmRtlAddGrowableFunctionTable(out DynamicTable: Pointer; FunctionTable: PWin64RuntimeFunction; EntryCount, MaximumEntryCount: Cardinal; RangeBase, RangeEnd: NativeUInt): Cardinal;
begin
  if (FunctionTable = nil) or (MaximumEntryCount = 0) or (EntryCount > MaximumEntryCount) or (RangeBase = 0) or (RangeEnd <= RangeBase) then Exit(1);
  DynamicTable := FunctionTable;
  Result := 0;
end;

procedure NativeAsmRtlGrowFunctionTable(DynamicTable: Pointer; NewEntryCount: Cardinal);
begin
end;

procedure NativeAsmRtlDeleteGrowableFunctionTable(DynamicTable: Pointer);
begin
end;
{$ELSE}
type
  TRtlAddGrowableFunctionTable = function(out DynamicTable: Pointer; FunctionTable: PWin64RuntimeFunction; EntryCount, MaximumEntryCount: Cardinal; RangeBase, RangeEnd: NativeUInt): Cardinal; stdcall;
  TRtlGrowFunctionTable = procedure(DynamicTable: Pointer; NewEntryCount: Cardinal); stdcall;
  TRtlDeleteGrowableFunctionTable = procedure(DynamicTable: Pointer); stdcall;

var
  GrowableAddProc: TRtlAddGrowableFunctionTable;
  GrowableGrowProc: TRtlGrowFunctionTable;
  GrowableDeleteProc: TRtlDeleteGrowableFunctionTable;

function NativeAsmRtlAddFunctionTable(FunctionTable: PWin64RuntimeFunction; EntryCount: Cardinal; BaseAddress: UInt64): Byte; stdcall; external 'kernel32.dll' name 'RtlAddFunctionTable';
function NativeAsmRtlDeleteFunctionTable(FunctionTable: PWin64RuntimeFunction): Byte; stdcall; external 'kernel32.dll' name 'RtlDeleteFunctionTable';

procedure ResolveGrowableFunctionTableApis;
var
  Module: HMODULE;
begin
  if Assigned(GrowableAddProc) and Assigned(GrowableGrowProc) and Assigned(GrowableDeleteProc) then Exit;
  Module := GetModuleHandle('ntdll.dll');
  if Module = 0 then raise EWin64UnwindError.Create('ntdll.dll is not loaded');
  @GrowableAddProc := GetProcAddress(Module, 'RtlAddGrowableFunctionTable');
  @GrowableGrowProc := GetProcAddress(Module, 'RtlGrowFunctionTable');
  @GrowableDeleteProc := GetProcAddress(Module, 'RtlDeleteGrowableFunctionTable');
  if not Assigned(GrowableAddProc) or not Assigned(GrowableGrowProc) or not Assigned(GrowableDeleteProc) then raise EWin64UnwindError.Create('Growable function tables require Windows 8 or later');
end;

function NativeAsmRtlAddGrowableFunctionTable(out DynamicTable: Pointer; FunctionTable: PWin64RuntimeFunction; EntryCount, MaximumEntryCount: Cardinal; RangeBase, RangeEnd: NativeUInt): Cardinal;
begin
  ResolveGrowableFunctionTableApis;
  Result := GrowableAddProc(DynamicTable, FunctionTable, EntryCount, MaximumEntryCount, RangeBase, RangeEnd);
end;

procedure NativeAsmRtlGrowFunctionTable(DynamicTable: Pointer; NewEntryCount: Cardinal);
begin
  ResolveGrowableFunctionTableApis;
  GrowableGrowProc(DynamicTable, NewEntryCount);
end;

procedure NativeAsmRtlDeleteGrowableFunctionTable(DynamicTable: Pointer);
begin
  ResolveGrowableFunctionTableApis;
  GrowableDeleteProc(DynamicTable);
end;
{$ENDIF}

function IsNonVolatileGpr(Reg: Integer): Boolean; inline;
begin
  Result := Reg in [3, 5, 6, 7, 12, 13, 14, 15];
end;

procedure PutWord(var B: TBytes; Offset: Integer; Value: Word); inline;
begin
  B[Offset] := Byte(Value);
  B[Offset + 1] := Byte(Value shr 8);
end;

procedure PutCardinal(var B: TBytes; Offset: Integer; Value: Cardinal); inline;
begin
  PutWord(B, Offset, Word(Value));
  PutWord(B, Offset + 2, Word(Value shr 16));
end;

procedure PutUInt64(var B: TBytes; Offset: Integer; Value: UInt64); inline;
begin
  PutCardinal(B, Offset, Cardinal(Value));
  PutCardinal(B, Offset + 4, Cardinal(Value shr 32));
end;

function AlignUpChecked(Value, Alignment: Integer): Integer; inline;
var
  R: Int64;
begin
  R := (Int64(Value) + Alignment - 1) and not Int64(Alignment - 1);
  if (R < 0) or (R > MaxInt) then raise EWin64UnwindError.Create('Unwind metadata size overflow');
  Result := Integer(R);
end;

constructor TWin64UnwindFunction.Create(BeginOffset: Cardinal);
begin
  inherited Create;
  FBeginOffset := BeginOffset;
  FEndOffset := BeginOffset;
  FPrologSize := -1;
  FFrameRegister := 0;
  FFrameOffset := 0;
end;

procedure TWin64UnwindFunction.AddOp(Kind: TOpKind; CodeOffset, Reg: Integer; Value: Cardinal);
var
  I: Integer;
begin
  if (CodeOffset <= 0) or (CodeOffset > 255) then raise EWin64UnwindError.CreateFmt('Unwind code offset %d is outside 1..255', [CodeOffset]);
  for I := 0 to FOpCount - 1 do if FOps[I].CodeOffset = CodeOffset then raise EWin64UnwindError.CreateFmt('Duplicate unwind code offset %d', [CodeOffset]);
  if FOpCount >= Length(FOps) then SetLength(FOps, FOpCount + 8);
  FOps[FOpCount].Kind := Kind;
  FOps[FOpCount].CodeOffset := Byte(CodeOffset);
  FOps[FOpCount].Reg := Reg;
  FOps[FOpCount].Value := Value;
  Inc(FOpCount);
end;

function TWin64UnwindFunction.EndFunction(EndOffset: Cardinal): TWin64UnwindFunction;
begin
  if EndOffset <= FBeginOffset then raise EWin64UnwindError.Create('Function end must be greater than function begin');
  FEndOffset := EndOffset;
  Result := Self;
end;

function TWin64UnwindFunction.EndProlog(PrologSize: Integer): TWin64UnwindFunction;
begin
  if (PrologSize < 0) or (PrologSize > 255) then raise EWin64UnwindError.CreateFmt('Prolog size %d is outside 0..255', [PrologSize]);
  FPrologSize := PrologSize;
  Result := Self;
end;

function TWin64UnwindFunction.PushNonVol(CodeOffset: Integer; Reg: TRegID): TWin64UnwindFunction;
begin
  if not IsNonVolatileGpr(Ord(Reg)) then raise EWin64UnwindError.CreateFmt('Register %d is not a Win64 nonvolatile GPR', [Ord(Reg)]);
  AddOp(uokPushNonVol, CodeOffset, Ord(Reg), 0);
  Result := Self;
end;

function TWin64UnwindFunction.AllocStack(CodeOffset: Integer; Size: Cardinal): TWin64UnwindFunction;
begin
  if (Size < 8) or ((Size and 7) <> 0) or (Size > $FFFFFFF8) then raise EWin64UnwindError.CreateFmt('Stack allocation %u is not encodable', [Size]);
  AddOp(uokAllocStack, CodeOffset, 0, Size);
  Result := Self;
end;

function TWin64UnwindFunction.SetFrame(CodeOffset: Integer; Reg: TRegID; Offset: Integer): TWin64UnwindFunction;
begin
  if not IsNonVolatileGpr(Ord(Reg)) then raise EWin64UnwindError.CreateFmt('Register %d is not a Win64 nonvolatile frame register', [Ord(Reg)]);
  if (Offset < 0) or (Offset > 240) or ((Offset and 15) <> 0) then raise EWin64UnwindError.CreateFmt('Frame offset %d must be 0..240 and 16-byte aligned', [Offset]);
  if FFrameRegister <> 0 then raise EWin64UnwindError.Create('Frame register is already defined');
  AddOp(uokSetFrame, CodeOffset, 0, 0);
  FFrameRegister := Ord(Reg);
  FFrameOffset := Offset div 16;
  Result := Self;
end;

function TWin64UnwindFunction.SaveNonVol(CodeOffset: Integer; Reg: TRegID; StackOffset: Cardinal): TWin64UnwindFunction;
begin
  if not IsNonVolatileGpr(Ord(Reg)) then raise EWin64UnwindError.CreateFmt('Register %d is not a Win64 nonvolatile GPR', [Ord(Reg)]);
  if (StackOffset and 7) <> 0 then raise EWin64UnwindError.CreateFmt('Nonvolatile save offset %u must be 8-byte aligned', [StackOffset]);
  AddOp(uokSaveNonVol, CodeOffset, Ord(Reg), StackOffset);
  Result := Self;
end;

function TWin64UnwindFunction.SaveXmm128(CodeOffset, XmmIndex: Integer; StackOffset: Cardinal): TWin64UnwindFunction;
begin
  if (XmmIndex < 6) or (XmmIndex > 15) then raise EWin64UnwindError.CreateFmt('XMM%d is not a Win64 nonvolatile XMM register', [XmmIndex]);
  if (StackOffset and 15) <> 0 then raise EWin64UnwindError.CreateFmt('XMM save offset %u must be 16-byte aligned', [StackOffset]);
  AddOp(uokSaveXmm128, CodeOffset, XmmIndex, StackOffset);
  Result := Self;
end;

function TWin64UnwindFunction.SetLanguageHandler(Handler: Pointer; const HandlerData: TBytes; Flags: Byte): TWin64UnwindFunction;
begin
  if Handler = nil then raise EWin64UnwindError.Create('Language handler is nil');
  if FLanguageHandler <> nil then raise EWin64UnwindError.Create('Language handler is already defined');
  if FChainTarget <> nil then raise EWin64UnwindError.Create('Chained unwind info cannot define a language handler');
  if (Flags = 0) or ((Flags and not (UNW_FLAG_EHANDLER or UNW_FLAG_UHANDLER)) <> 0) then raise EWin64UnwindError.Create('Language handler flags are invalid');
  FLanguageHandler := Handler;
  FHandlerFlags := Flags;
  SetLength(FHandlerData, Length(HandlerData));
  if Length(HandlerData) <> 0 then Move(HandlerData[0], FHandlerData[0], Length(HandlerData));
  Result := Self;
end;

function TWin64UnwindFunction.ExceptionHandler(Handler: Pointer; const HandlerData: TBytes): TWin64UnwindFunction;
begin
  Result := SetLanguageHandler(Handler, HandlerData, UNW_FLAG_EHANDLER);
end;

function TWin64UnwindFunction.UnwindHandler(Handler: Pointer; const HandlerData: TBytes): TWin64UnwindFunction;
begin
  Result := SetLanguageHandler(Handler, HandlerData, UNW_FLAG_UHANDLER);
end;

function TWin64UnwindFunction.ExceptionAndUnwindHandler(Handler: Pointer; const HandlerData: TBytes): TWin64UnwindFunction;
begin
  Result := SetLanguageHandler(Handler, HandlerData, UNW_FLAG_EHANDLER or UNW_FLAG_UHANDLER);
end;

function TWin64UnwindFunction.ChainTo(Parent: TWin64UnwindFunction): TWin64UnwindFunction;
begin
  if Parent = nil then raise EWin64UnwindError.Create('Chained unwind target is nil');
  if Parent = Self then raise EWin64UnwindError.Create('Chained unwind info cannot reference itself');
  if FLanguageHandler <> nil then raise EWin64UnwindError.Create('Chained unwind info cannot define a language handler');
  if FChainTarget <> nil then raise EWin64UnwindError.Create('Chained unwind target is already defined');
  FChainTarget := Parent;
  Result := Self;
end;

function TWin64UnwindFunction.SlotCount: Integer;
var
  I: Integer;
  Op: TOp;
begin
  Result := 0;
  for I := 0 to FOpCount - 1 do
  begin
    Op := FOps[I];
    case Op.Kind of
      uokPushNonVol, uokSetFrame: Inc(Result);
      uokAllocStack:
        if Op.Value <= 128 then Inc(Result) else if Op.Value <= $7FFF8 then Inc(Result, 2) else Inc(Result, 3);
      uokSaveNonVol:
        if Op.Value <= $7FFF8 then Inc(Result, 2) else Inc(Result, 3);
      uokSaveXmm128:
        if Op.Value <= $FFFF0 then Inc(Result, 2) else Inc(Result, 3);
    end;
  end;
end;

procedure TWin64UnwindFunction.Validate;
var
  I, Slots, FrameCodeOffset: Integer;
  Op: TOp;
begin
  if FEndOffset <= FBeginOffset then raise EWin64UnwindError.Create('Function end was not defined');
  if FPrologSize < 0 then raise EWin64UnwindError.Create('Prolog end was not defined');
  if Cardinal(FPrologSize) > FEndOffset - FBeginOffset then raise EWin64UnwindError.Create('Prolog extends beyond function end');
  FrameCodeOffset := -1;
  for I := 0 to FOpCount - 1 do
  begin
    Op := FOps[I];
    if Op.CodeOffset > FPrologSize then raise EWin64UnwindError.CreateFmt('Unwind code offset %d exceeds prolog size %d', [Op.CodeOffset, FPrologSize]);
    if Op.Kind = uokSetFrame then FrameCodeOffset := Op.CodeOffset;
  end;
  if FrameCodeOffset >= 0 then
    for I := 0 to FOpCount - 1 do
    begin
      Op := FOps[I];
      if (Op.Kind in [uokSaveNonVol, uokSaveXmm128]) and (Op.CodeOffset < FrameCodeOffset) then raise EWin64UnwindError.Create('Stack-offset saves must follow UWOP_SET_FPREG when a frame register is used');
    end;
  if FChainTarget <> nil then
    for I := 0 to FOpCount - 1 do
      if FOps[I].Kind <> uokSaveNonVol then raise EWin64UnwindError.Create('Chained unwind info supports only UWOP_SAVE_NONVOL operations');
  Slots := SlotCount;
  if Slots > 255 then raise EWin64UnwindError.CreateFmt('Unwind code slot count %d exceeds 255', [Slots]);
end;

function TWin64UnwindFunction.BuildUnwindInfo(HandlerRva: Cardinal; ChainEntry: PWin64RuntimeFunction): TBytes;
var
  Order: array of Integer;
  I, J, T, P, Slots, EncodedSize, HandlerOffset: Integer;
  Op: TOp;
  W: Word;
begin
  Validate;
  Slots := SlotCount;
  EncodedSize := 4 + ((Slots + 1) and not 1) * 2;
  HandlerOffset := EncodedSize;
  if FLanguageHandler <> nil then
  begin
    if Length(FHandlerData) > MaxInt - EncodedSize - 4 then raise EWin64UnwindError.Create('Exception handler data size overflow');
    EncodedSize := AlignUpChecked(EncodedSize + 4 + Length(FHandlerData), 4);
  end
  else if FChainTarget <> nil then
  begin
    if EncodedSize > MaxInt - SizeOf(TWin64RuntimeFunction) then raise EWin64UnwindError.Create('Chained unwind metadata size overflow');
    Inc(EncodedSize, SizeOf(TWin64RuntimeFunction));
  end;
  SetLength(Result, EncodedSize);
  if EncodedSize <> 0 then FillChar(Result[0], EncodedSize, 0);
  Result[0] := 1;
  if FLanguageHandler <> nil then Result[0] := Result[0] or (FHandlerFlags shl 3) else if FChainTarget <> nil then Result[0] := Result[0] or (UNW_FLAG_CHAININFO shl 3);
  Result[1] := Byte(FPrologSize);
  Result[2] := Byte(Slots);
  Result[3] := Byte((FFrameOffset shl 4) or FFrameRegister);
  SetLength(Order, FOpCount);
  for I := 0 to FOpCount - 1 do Order[I] := I;
  for I := 0 to FOpCount - 2 do
    for J := I + 1 to FOpCount - 1 do
      if FOps[Order[J]].CodeOffset > FOps[Order[I]].CodeOffset then
      begin
        T := Order[I];
        Order[I] := Order[J];
        Order[J] := T;
      end;
  P := 4;
  for I := 0 to FOpCount - 1 do
  begin
    Op := FOps[Order[I]];
    Result[P] := Op.CodeOffset;
    case Op.Kind of
      uokPushNonVol:
        begin
          Result[P + 1] := Byte((Op.Reg shl 4) or UWOP_PUSH_NONVOL);
          Inc(P, 2);
        end;
      uokAllocStack:
        begin
          if Op.Value <= 128 then
          begin
            Result[P + 1] := Byte((((Op.Value - 8) div 8) shl 4) or UWOP_ALLOC_SMALL);
            Inc(P, 2);
          end
          else if Op.Value <= $7FFF8 then
          begin
            Result[P + 1] := UWOP_ALLOC_LARGE;
            PutWord(Result, P + 2, Word(Op.Value div 8));
            Inc(P, 4);
          end
          else
          begin
            Result[P + 1] := Byte($10 or UWOP_ALLOC_LARGE);
            PutCardinal(Result, P + 2, Op.Value);
            Inc(P, 6);
          end;
        end;
      uokSetFrame:
        begin
          Result[P + 1] := UWOP_SET_FPREG;
          Inc(P, 2);
        end;
      uokSaveNonVol:
        begin
          if Op.Value <= $7FFF8 then
          begin
            Result[P + 1] := Byte((Op.Reg shl 4) or UWOP_SAVE_NONVOL);
            PutWord(Result, P + 2, Word(Op.Value div 8));
            Inc(P, 4);
          end
          else
          begin
            Result[P + 1] := Byte((Op.Reg shl 4) or UWOP_SAVE_NONVOL_FAR);
            PutCardinal(Result, P + 2, Op.Value);
            Inc(P, 6);
          end;
        end;
      uokSaveXmm128:
        begin
          if Op.Value <= $FFFF0 then
          begin
            Result[P + 1] := Byte((Op.Reg shl 4) or UWOP_SAVE_XMM128);
            W := Word(Op.Value div 16);
            PutWord(Result, P + 2, W);
            Inc(P, 4);
          end
          else
          begin
            Result[P + 1] := Byte((Op.Reg shl 4) or UWOP_SAVE_XMM128_FAR);
            PutCardinal(Result, P + 2, Op.Value);
            Inc(P, 6);
          end;
        end;
    end;
  end;
  if FLanguageHandler <> nil then
  begin
    PutCardinal(Result, HandlerOffset, HandlerRva);
    if Length(FHandlerData) <> 0 then Move(FHandlerData[0], Result[HandlerOffset + 4], Length(FHandlerData));
  end
  else if (FChainTarget <> nil) and (ChainEntry <> nil) then
  begin
    PutCardinal(Result, HandlerOffset, ChainEntry^.BeginAddress);
    PutCardinal(Result, HandlerOffset + 4, ChainEntry^.EndAddress);
    PutCardinal(Result, HandlerOffset + 8, ChainEntry^.UnwindData);
  end;
end;

function TWin64UnwindPlan.AddFunction(BeginOffset: Cardinal): TWin64UnwindFunction;
begin
  if FCount >= Length(FFunctions) then SetLength(FFunctions, FCount + 4);
  Result := TWin64UnwindFunction.Create(BeginOffset);
  FFunctions[FCount] := Result;
  Inc(FCount);
end;

destructor TWin64UnwindPlan.Destroy;
var
  I: Integer;
begin
  for I := 0 to FCount - 1 do FFunctions[I].Free;
  inherited;
end;

procedure TWin64UnwindPlan.Build(CodeSize: Integer; MetadataRva: Cardinal; out Metadata: TBytes; out RuntimeFunctions: TWin64RuntimeFunctionArray);
begin
  BuildAt(CodeSize, 0, MetadataRva, Metadata, RuntimeFunctions);
end;

procedure TWin64UnwindPlan.BuildAt(CodeSize: Integer; ImageRva, MetadataRva: Cardinal; out Metadata: TBytes; out RuntimeFunctions: TWin64RuntimeFunctionArray);
var
  Order: array of Integer;
  Infos: array of TBytes;
  I, J, T, XDataSize, Total, P, ThunkP, HandlerCount, TargetIndex: Integer;
  F, Earlier: TWin64UnwindFunction;
  HandlerRva: Cardinal;
  ChainEntry: PWin64RuntimeFunction;

  function ContainsFunction(AFunction: TWin64UnwindFunction): Boolean;
  var
    K: Integer;
  begin
    Result := False;
    for K := 0 to FCount - 1 do
      if FFunctions[K] = AFunction then Exit(True);
  end;

  function SortedIndex(AFunction: TWin64UnwindFunction): Integer;
  var
    K: Integer;
  begin
    for K := 0 to FCount - 1 do
      if FFunctions[Order[K]] = AFunction then Exit(K);
    Result := -1;
  end;

  function ChainsThrough(AFunction, Ancestor: TWin64UnwindFunction): Boolean;
  var
    K: Integer;
    Node: TWin64UnwindFunction;
  begin
    Result := False;
    Node := AFunction.FChainTarget;
    for K := 0 to FCount - 1 do
    begin
      if Node = nil then Exit;
      if Node = Ancestor then Exit(True);
      Node := Node.FChainTarget;
    end;
  end;

begin
  if FCount = 0 then raise EWin64UnwindError.Create('Unwind plan has no functions');
  if CodeSize <= 0 then raise EWin64UnwindError.Create('Code size must be positive');
  if (MetadataRva and 3) <> 0 then raise EWin64UnwindError.Create('Unwind metadata RVA must be DWORD aligned');
  if Cardinal(CodeSize) > High(Cardinal) - ImageRva then raise EWin64UnwindError.Create('Code RVA overflow');
  if MetadataRva < ImageRva + Cardinal(CodeSize) then raise EWin64UnwindError.Create('Unwind metadata RVA overlaps code');
  SetLength(Order, FCount);
  SetLength(Infos, FCount);
  for I := 0 to FCount - 1 do
  begin
    FFunctions[I].Validate;
    if FFunctions[I].EndOffset > Cardinal(CodeSize) then raise EWin64UnwindError.CreateFmt('Function end %u exceeds code size %d', [FFunctions[I].EndOffset, CodeSize]);
    if (FFunctions[I].FChainTarget <> nil) and not ContainsFunction(FFunctions[I].FChainTarget) then raise EWin64UnwindError.Create('Chained unwind target belongs to another plan');
    Order[I] := I;
  end;
  for I := 0 to FCount - 2 do
    for J := I + 1 to FCount - 1 do
      if FFunctions[Order[J]].BeginOffset < FFunctions[Order[I]].BeginOffset then
      begin
        T := Order[I];
        Order[I] := Order[J];
        Order[J] := T;
      end;
  for I := 0 to FCount - 1 do
  begin
    F := FFunctions[Order[I]];
    if (F.FChainTarget <> nil) and (SortedIndex(F.FChainTarget) >= I) then raise EWin64UnwindError.Create('Chained unwind target must precede the chained function');
  end;
  for I := 1 to FCount - 1 do
  begin
    F := FFunctions[Order[I]];
    Earlier := FFunctions[Order[I - 1]];
    if F.BeginOffset = Earlier.BeginOffset then raise EWin64UnwindError.Create('Runtime function begin addresses must be unique');
    for J := 0 to I - 1 do
    begin
      Earlier := FFunctions[Order[J]];
      if (F.BeginOffset < Earlier.EndOffset) and not ChainsThrough(F, Earlier) then raise EWin64UnwindError.Create('Runtime function ranges overlap without a chained unwind relationship');
    end;
  end;
  XDataSize := 0;
  HandlerCount := 0;
  for I := 0 to FCount - 1 do
  begin
    F := FFunctions[Order[I]];
    Infos[I] := F.BuildUnwindInfo(0, nil);
    if Length(Infos[I]) > MaxInt - XDataSize then raise EWin64UnwindError.Create('Unwind metadata size overflow');
    if Cardinal(XDataSize) > High(Cardinal) - MetadataRva then raise EWin64UnwindError.Create('Unwind metadata RVA overflow');
    if Cardinal(Length(Infos[I])) > High(Cardinal) - MetadataRva - Cardinal(XDataSize) then raise EWin64UnwindError.Create('Unwind metadata RVA overflow');
    Inc(XDataSize, Length(Infos[I]));
    if F.FLanguageHandler <> nil then Inc(HandlerCount);
  end;
  if HandlerCount <> 0 then
  begin
    Total := AlignUpChecked(XDataSize, HandlerThunkAlignment);
    if HandlerCount > (MaxInt - Total) div HandlerThunkSize then raise EWin64UnwindError.Create('Exception handler thunk size overflow');
    Inc(Total, HandlerCount * HandlerThunkSize);
  end
  else
    Total := XDataSize;
  if Cardinal(Total) > High(Cardinal) - MetadataRva then raise EWin64UnwindError.Create('Unwind metadata RVA overflow');
  SetLength(Metadata, Total);
  if Total <> 0 then FillChar(Metadata[0], Total, 0);
  SetLength(RuntimeFunctions, FCount);
  P := 0;
  for I := 0 to FCount - 1 do
  begin
    F := FFunctions[Order[I]];
    if F.BeginOffset > High(Cardinal) - ImageRva then raise EWin64UnwindError.Create('Runtime function begin RVA overflow');
    if F.EndOffset > High(Cardinal) - ImageRva then raise EWin64UnwindError.Create('Runtime function end RVA overflow');
    RuntimeFunctions[I].BeginAddress := ImageRva + F.BeginOffset;
    RuntimeFunctions[I].EndAddress := ImageRva + F.EndOffset;
    RuntimeFunctions[I].UnwindData := MetadataRva + Cardinal(P);
    Inc(P, Length(Infos[I]));
  end;
  P := 0;
  if HandlerCount <> 0 then ThunkP := AlignUpChecked(XDataSize, HandlerThunkAlignment) else ThunkP := XDataSize;
  for I := 0 to FCount - 1 do
  begin
    F := FFunctions[Order[I]];
    HandlerRva := 0;
    ChainEntry := nil;
    if F.FLanguageHandler <> nil then
    begin
      HandlerRva := MetadataRva + Cardinal(ThunkP);
      Metadata[ThunkP] := $48;
      Metadata[ThunkP + 1] := $B8;
      PutUInt64(Metadata, ThunkP + 2, UInt64(NativeUInt(F.FLanguageHandler)));
      Metadata[ThunkP + 10] := $FF;
      Metadata[ThunkP + 11] := $E0;
      Inc(ThunkP, HandlerThunkSize);
    end
    else if F.FChainTarget <> nil then
    begin
      TargetIndex := SortedIndex(F.FChainTarget);
      ChainEntry := @RuntimeFunctions[TargetIndex];
    end;
    Infos[I] := F.BuildUnwindInfo(HandlerRva, ChainEntry);
    if Length(Infos[I]) <> 0 then Move(Infos[I][0], Metadata[P], Length(Infos[I]));
    Inc(P, Length(Infos[I]));
  end;
end;

constructor TWin64UnwindRegistration.Create(BaseAddress: Pointer; const Entries: TWin64RuntimeFunctionArray);
var
  I: Integer;
begin
  inherited Create;
  if BaseAddress = nil then raise EWin64UnwindError.Create('RtlAddFunctionTable base address is nil');
  if Length(Entries) = 0 then raise EWin64UnwindError.Create('RtlAddFunctionTable requires at least one entry');
  FBaseAddress := UInt64(NativeUInt(BaseAddress));
  SetLength(FEntries, Length(Entries));
  for I := 0 to High(Entries) do
  begin
    FEntries[I] := Entries[I];
    if FEntries[I].EndAddress <= FEntries[I].BeginAddress then raise EWin64UnwindError.Create('Runtime function entry has an invalid range');
    if (I > 0) and (FEntries[I].BeginAddress <= FEntries[I - 1].BeginAddress) then raise EWin64UnwindError.Create('Runtime function table is not strictly sorted by begin address');
    if FBaseAddress > High(UInt64) - UInt64(FEntries[I].EndAddress) then raise EWin64UnwindError.Create('Runtime function address overflow');
    if FBaseAddress > High(UInt64) - UInt64(FEntries[I].UnwindData) then raise EWin64UnwindError.Create('UNWIND_INFO address overflow');
    if ((FBaseAddress + FEntries[I].UnwindData) and 3) <> 0 then raise EWin64UnwindError.Create('UNWIND_INFO address is not DWORD aligned');
  end;
  if (NativeUInt(@FEntries[0]) and 3) <> 0 then raise EWin64UnwindError.Create('Runtime function table is not DWORD aligned');
  if NativeAsmRtlAddFunctionTable(@FEntries[0], Cardinal(Length(FEntries)), FBaseAddress) = 0 then raise EWin64UnwindError.Create('RtlAddFunctionTable failed');
  FRegistered := True;
end;

destructor TWin64UnwindRegistration.Destroy;
begin
  Unregister;
  inherited;
end;

function TWin64UnwindRegistration.Unregister: Boolean;
begin
  if not FRegistered then Exit(True);
  Result := NativeAsmRtlDeleteFunctionTable(@FEntries[0]) <> 0;
  if Result then FRegistered := False;
end;

constructor TWin64GrowableUnwindRegistration.Create(RangeBase: Pointer; RangeSize: NativeUInt; MaximumEntryCount: Cardinal);
var
  Base, EndAddress: NativeUInt;
begin
  inherited Create;
  if RangeBase = nil then raise EWin64UnwindError.Create('Growable function table range base is nil');
  if (RangeSize = 0) or (RangeSize > High(Cardinal)) then raise EWin64UnwindError.Create('Growable function table range size is invalid');
  if (MaximumEntryCount = 0) or (MaximumEntryCount > Cardinal(MaxInt)) then raise EWin64UnwindError.Create('Growable function table capacity is invalid');
  Base := NativeUInt(RangeBase);
  EndAddress := Base + RangeSize;
  if EndAddress <= Base then raise EWin64UnwindError.Create('Growable function table range overflow');
  FRangeBase := Base;
  FRangeEnd := EndAddress;
  FMaximumEntryCount := MaximumEntryCount;
  SetLength(FEntries, Integer(MaximumEntryCount));
  if (NativeUInt(@FEntries[0]) and 3) <> 0 then raise EWin64UnwindError.Create('Growable runtime function table is not DWORD aligned');
  FDynamicTable := nil;
  if NativeAsmRtlAddGrowableFunctionTable(FDynamicTable, @FEntries[0], 0, FMaximumEntryCount, Base, EndAddress) <> 0 then raise EWin64UnwindError.Create('RtlAddGrowableFunctionTable failed');
  FRegistered := True;
end;

destructor TWin64GrowableUnwindRegistration.Destroy;
begin
  Unregister;
  inherited;
end;

function TWin64GrowableUnwindRegistration.CanAdd(EntryCount: Cardinal): Boolean;
begin
  Result := FRegistered and (EntryCount <= FMaximumEntryCount - FEntryCount);
end;

procedure TWin64GrowableUnwindRegistration.AddEntries(const Entries: TWin64RuntimeFunctionArray);
var
  I, Dest: Integer;
  E: TWin64RuntimeFunction;
  RangeSize: UInt64;
begin
  if not FRegistered then raise EWin64UnwindError.Create('Growable function table is not registered');
  if Length(Entries) = 0 then raise EWin64UnwindError.Create('Growable function table append is empty');
  if not CanAdd(Cardinal(Length(Entries))) then raise EWin64UnwindError.Create('Growable function table capacity exceeded');
  RangeSize := FRangeEnd - FRangeBase;
  for I := 0 to High(Entries) do
  begin
    E := Entries[I];
    if E.EndAddress <= E.BeginAddress then raise EWin64UnwindError.Create('Growable runtime function entry has an invalid range');
    if UInt64(E.EndAddress) > RangeSize then raise EWin64UnwindError.Create('Growable runtime function entry exceeds registered range');
    if UInt64(E.UnwindData) >= RangeSize then raise EWin64UnwindError.Create('Growable UNWIND_INFO exceeds registered range');
    if ((FRangeBase + E.UnwindData) and 3) <> 0 then raise EWin64UnwindError.Create('Growable UNWIND_INFO address is not DWORD aligned');
    if (I > 0) and (E.BeginAddress <= Entries[I - 1].BeginAddress) then raise EWin64UnwindError.Create('Growable runtime function append is not strictly sorted');
    if (I = 0) and (FEntryCount <> 0) and (E.BeginAddress <= FEntries[FEntryCount - 1].BeginAddress) then raise EWin64UnwindError.Create('Growable runtime function append does not preserve sort order');
  end;
  Dest := Integer(FEntryCount);
  for I := 0 to High(Entries) do FEntries[Dest + I] := Entries[I];
  Inc(FEntryCount, Cardinal(Length(Entries)));
  NativeAsmRtlGrowFunctionTable(FDynamicTable, FEntryCount);
end;

procedure TWin64GrowableUnwindRegistration.Unregister;
begin
  if not FRegistered then Exit;
  NativeAsmRtlDeleteGrowableFunctionTable(FDynamicTable);
  FDynamicTable := nil;
  FRegistered := False;
end;

end.
