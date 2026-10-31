unit NativeAsm.Tests.EvexRuntime;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.InstructionDB,
  NativeAsm.Evex.Db,
  NativeAsm.Evex.Encoder,
  NativeAsm.Opmask.Encoder,
  NativeAsm.X86.Model;

type
  TEvexRuntimeVector = packed record
    case Integer of
      0: (Bytes: array[0..63] of Byte);
      1: (Singles: array[0..15] of Single);
      2: (Doubles: array[0..7] of Double);
      3: (DWords: array[0..15] of Cardinal);
      4: (QWords: array[0..7] of UInt64);
      5: (SignedDWords: array[0..15] of Integer);
      6: (SignedQWords: array[0..7] of Int64);
  end;

  TEvexRuntimeContext = packed record
    Left: TEvexRuntimeVector;
    Right: TEvexRuntimeVector;
    Destination: TEvexRuntimeVector;
    Indices: TEvexRuntimeVector;
    Output: TEvexRuntimeVector;
    Mask: Cardinal;
    MaskAfter: Cardinal;
    RequestedMxcsr: Cardinal;
    SavedMxcsr: Cardinal;
    ResultMxcsr: Cardinal;
    RestoredMxcsr: Cardinal;
    Memory: Pointer;
  end;

  [TestFixture]
  TEvexRuntimeTests = class
  private
    procedure CheckContextLayout;
    procedure CheckBytes(const Expected, Actual: array of Byte; const Name: string);
    procedure CheckVector(const Expected, Actual: TEvexRuntimeVector; const Name: string);
    procedure RequireRuntime(RequiresVL: Boolean);
    procedure RunForm(FormIndex: Integer; var Data: TEvexRuntimeContext; const Options: TEvexOptions;
      Rounding: TEvexRoundingMode = erNone; Sae: Boolean = False; Disp: Integer = 0; Scale: TX86Scale = xs4);
    procedure VectorCase(FormIndex: Integer; Mask: Cardinal; Zeroing, Unmasked, Guarded: Boolean; Disp: Integer = 0);
    procedure VectorGroup(RequiresVL: Boolean; Kind: TEvexRmKind; Guarded: Boolean = False);
    procedure VsibCase(FormIndex: Integer; Mask: Cardinal; Guarded, NullBase: Boolean; Disp: Integer = 0);
    procedure VsibGroup(RequiresVL: Boolean; Layout: TEvexOperandLayout; Guarded: Boolean = False; NullBase: Boolean = False);
    procedure RoundingCases(IsDouble: Boolean);
    procedure MoveCase(FormIndex: Integer; Mask: Cardinal; Zeroing, Unmasked: Boolean; MemoryMode: Integer = 0; Disp: Integer = 0);
    procedure MoveGroup(RequiresVL: Boolean; Kind: TEvexRmKind; Store: Boolean);
  public
    [Test] procedure ContextLayoutContract;
    [Test] procedure KernelWrapperGoldenBytes;
    [Test] procedure FormSelectionCoverage;
    [Test] procedure FoundationRegisterSemantics;
    [Test] procedure FoundationMemorySemantics;
    [Test] procedure FoundationBroadcastSemantics;
    [Test] procedure VlRegisterSemantics;
    [Test] procedure VlMemorySemantics;
    [Test] procedure VlBroadcastSemantics;
    [Test] procedure FoundationGatherSemantics;
    [Test] procedure FoundationScatterSemantics;
    [Test] procedure VlGatherSemantics;
    [Test] procedure VlScatterSemantics;
    [Test] procedure ZeroMaskMergeAndZeroing;
    [Test] procedure NoMaskIgnoresK1;
    [Test] procedure SingleEmbeddedRounding;
    [Test] procedure DoubleEmbeddedRounding;
    [Test] procedure StandaloneSaeMinMax;
    [Test] procedure StandaloneSaeConversion;
    [Test] procedure MinMaxSignedZero;
    [Test] procedure GuardedFoundationMemoryFootprints;
    [Test] procedure GuardedVlMemoryFootprints;
    [Test] procedure GatherMaskedGuardPage;
    [Test] procedure ScatterMaskedGuardPage;
    [Test] procedure GatherZeroMaskNullBase;
    [Test] procedure ScatterZeroMaskNullBase;
    [Test] procedure CompressedDisplacementSemantics;
    [Test] procedure FoundationMoveRegisterSemantics;
    [Test] procedure FoundationMoveLoadSemantics;
    [Test] procedure FoundationMoveStoreSemantics;
    [Test] procedure VlMoveRegisterSemantics;
    [Test] procedure VlMoveLoadSemantics;
    [Test] procedure VlMoveStoreSemantics;
    [Test] procedure MoveGuardedMemoryFootprints;
    [Test] procedure MoveMaskedGuardPage;
    [Test] procedure MoveZeroMaskNullBase;
    [Test] procedure MoveCompressedDisplacements;
  end;

implementation

uses
  Winapi.Windows,
  DUnitX.Exceptions,
  NativeAsm.Types,
  NativeAsm.Builder,
  NativeAsm.Extensions,
  NativeAsm.Simd.Types,
  NativeAsm.Avx,
  NativeAsm.Evex.Cpu;

const
  CLoadVectors: array[0..26] of Byte = (
    $62, $F1, $7C, $48, $10, $41, $02, $62, $F1, $7C, $48, $10, $09, $62, $F1, $7C,
    $48, $10, $51, $01, $62, $F1, $7C, $48, $10, $59, $03
  );
  CStoreVector: array[0..6] of Byte = (
    $62, $F1, $7C, $48, $11, $41, $04
  );
  CLoadMask: array[0..3] of Byte = (
    $C5, $F8, $92, $C8
  );
  CStoreMask: array[0..3] of Byte = (
    $C5, $F8, $93, $C1
  );
  CSetupGolden: array[0..57] of Byte = (
    $0F, $AE, $99, $4C, $01, $00, $00, $0F, $AE, $91, $48, $01, $00, $00, $62, $F1,
    $7C, $48, $10, $41, $02, $62, $F1, $7C, $48, $10, $09, $62, $F1, $7C, $48, $10,
    $51, $01, $62, $F1, $7C, $48, $10, $59, $03, $8B, $81, $40, $01, $00, $00, $C5,
    $F8, $92, $C8, $48, $8B, $91, $58, $01, $00, $00
  );
  CFinishGolden: array[0..41] of Byte = (
    $62, $F1, $7C, $48, $11, $41, $04, $C5, $F8, $93, $C1, $89, $81, $44, $01, $00,
    $00, $0F, $AE, $99, $50, $01, $00, $00, $0F, $AE, $91, $4C, $01, $00, $00, $0F,
    $AE, $99, $54, $01, $00, $00, $C5, $F8, $77, $C3
  );
  CMxcsrSaveGolden: array[0..3] of Byte = (
    $0F, $AE, $19, $C3
  );
  CMxcsrRestoreGolden: array[0..3] of Byte = (
    $0F, $AE, $11, $C3
  );

type
  TGuardedRuntimeMemory = class
  private
    FBase: Pointer;
    FPageSize: Cardinal;
  public
    constructor Create;
    destructor Destroy; override;
    function At(Offset: Integer): Pointer;
    property Base: Pointer read FBase;
    property PageSize: Cardinal read FPageSize;
  end;

constructor TGuardedRuntimeMemory.Create;
var
  Info: TSystemInfo;
  OldProtect: Cardinal;
begin
  inherited Create;
  GetSystemInfo(Info);
  FPageSize := Info.dwPageSize;
  FBase := VirtualAlloc(nil, NativeUInt(FPageSize) * 2, MEM_RESERVE or MEM_COMMIT, PAGE_READWRITE);
  if FBase = nil then RaiseLastOSError;
  if not VirtualProtect(Pointer(NativeUInt(FBase) + FPageSize), FPageSize, PAGE_NOACCESS, OldProtect) then RaiseLastOSError;
end;

destructor TGuardedRuntimeMemory.Destroy;
begin
  if FBase <> nil then VirtualFree(FBase, 0, MEM_RELEASE);
  inherited Destroy;
end;

function TGuardedRuntimeMemory.At(Offset: Integer): Pointer;
begin
  if (Offset < 0) or (Cardinal(Offset) >= FPageSize) then raise EArgumentOutOfRangeException.Create('Guarded memory offset');
  Result := Pointer(NativeUInt(FBase) + NativeUInt(Offset));
end;

function VectorBytes(Length: TDbVectorLength): Integer;
begin
  case Length of
    dbvl128: Result := 16;
    dbvl256: Result := 32;
    dbvl512: Result := 64;
  else
    raise EArgumentOutOfRangeException.Create('Runtime vector length');
  end;
end;

function VectorOperand(ID: Integer; Length: TDbVectorLength): TX86Operand;
var
  Width: TX86RegisterWidth;
begin
  case Length of
    dbvl128: Width := xrw128;
    dbvl256: Width := xrw256;
    dbvl512: Width := xrw512;
  else
    raise EArgumentOutOfRangeException.Create('Runtime vector operand');
  end;
  Result := TX86Operand.RegOp(TX86RegisterRef.Vec(ID, Width));
end;

function FormOperands(FormIndex, Disp: Integer; Scale: TX86Scale): TArray<TX86Operand>;
var
  F: PEvexDbForm;
  Address: TX86Address;
  Rm: TX86Operand;
begin
  F := TEvexInstructionDb.Form(FormIndex);
  if F^.RmKind = ermRegister then Rm := VectorOperand(2, F^.RmRegisterLength)
  else
  begin
    Address := TX86Address.BaseDisp(TX86RegisterRef.Gp(2, xrw64), Disp);
    if F^.RmKind = ermVsib then
      Address := TX86Address.BaseIndex(TX86RegisterRef.Gp(2, xrw64), VectorOperand(3, F^.VsibIndexLength).Reg, Scale, Disp);
    Rm := TX86Operand.MemOp(TX86MemoryOperand.Create(Address, F^.RmSize));
  end;
  case F^.Layout of
    eolRvm: Result := TArray<TX86Operand>.Create(VectorOperand(0, F^.RegisterLength), VectorOperand(1, F^.VectorLength), Rm);
    eolRm, eolGather: Result := TArray<TX86Operand>.Create(VectorOperand(0, F^.RegisterLength), Rm);
    eolScatter, eolMr: Result := TArray<TX86Operand>.Create(Rm, VectorOperand(0, F^.RegisterLength));
  else
    raise EArgumentOutOfRangeException.Create('Runtime operand layout');
  end;
end;

function FormOptions(FormIndex: Integer; Zeroing: Boolean = False; Unmasked: Boolean = False): TEvexOptions;
begin
  Result := Default(TEvexOptions);
  if not Unmasked then Result.MaskID := 1;
  Result.Zeroing := Zeroing;
  Result.Broadcast := TEvexInstructionDb.Form(FormIndex)^.RmKind = ermBroadcast;
end;

function EncodeVectorTransfer(RegisterID, Offset: Integer; Store: Boolean = False): TBytes;
var
  R, M: TX86Operand;
begin
  R := VectorOperand(RegisterID, dbvl512);
  M := TX86Operand.MemOp(TX86MemoryOperand.Create(TX86Address.BaseDisp(TX86RegisterRef.Gp(1, xrw64), Offset), xms512));
  if Store then Result := TEvexInstructionEncoder.Encode('vmovups', [M, R])
  else Result := TEvexInstructionEncoder.Encode('vmovups', [R, M]);
end;

function EncodeMaskTransfer(Store: Boolean = False): TBytes;
var
  K, R: TX86Operand;
begin
  K := TX86Operand.RegOp(TX86RegisterRef.Mask(1));
  R := TX86Operand.RegOp(TX86RegisterRef.Gp(0, xrw32));
  if Store then Result := TOpmaskInstructionEncoder.Encode('kmovw', [R, K])
  else Result := TOpmaskInstructionEncoder.Encode('kmovw', [K, R]);
end;

function BuildSetup: TBytes;
var
  B: TAsmBuilder;
begin
  B := TAsmBuilder.New;
  try
    B.Stmxcsr(DWordPtr(ridRCX, 332)).Ldmxcsr(DWordPtr(ridRCX, 328));
    B.EmitBytes(EncodeVectorTransfer(0, 128)).EmitBytes(EncodeVectorTransfer(1, 0));
    B.EmitBytes(EncodeVectorTransfer(2, 64)).EmitBytes(EncodeVectorTransfer(3, 192));
    B.Mov(EAX, DWordPtr(ridRCX, 320)).EmitBytes(EncodeMaskTransfer).Mov(RDX, QWordPtr(ridRCX, 344));
    Result := B.Build;
  finally
    B.Free;
  end;
end;

function BuildFinish: TBytes;
var
  B: TAsmBuilder;
begin
  B := TAsmBuilder.New;
  try
    B.EmitBytes(EncodeVectorTransfer(0, 256, True)).EmitBytes(EncodeMaskTransfer(True)).Mov(DWordPtr(ridRCX, 324), EAX);
    B.Stmxcsr(DWordPtr(ridRCX, 336)).Ldmxcsr(DWordPtr(ridRCX, 332)).Stmxcsr(DWordPtr(ridRCX, 340)).Vzeroupper.Ret;
    Result := B.Build;
  finally
    B.Free;
  end;
end;

function BuildMxcsrAccess(Load: Boolean): TBytes;
var
  B: TAsmBuilder;
begin
  B := TAsmBuilder.New;
  try
    if Load then B.Ldmxcsr(DWordPtr(ridRCX)) else B.Stmxcsr(DWordPtr(ridRCX));
    B.Ret;
    Result := B.Build;
  finally
    B.Free;
  end;
end;

function ElementBytes(const Name: string): Integer;
begin
  if (Name = 'vaddps') or (Name = 'vminps') or (Name = 'vmaxps') or (Name = 'vpxord') then Exit(4);
  if (Name = 'vaddpd') or (Name = 'vminpd') or (Name = 'vmaxpd') or (Name = 'vpxorq') or
    (Name = 'vcvtps2pd') or (Name = 'vcvtdq2pd') then Exit(8);
  raise EArgumentException.Create('No scalar runtime oracle for ' + Name);
end;

procedure InitializeVectorCase(const Name: string; out Data: TEvexRuntimeContext);
var
  I: Integer;
begin
  Data := Default(TEvexRuntimeContext);
  Data.RequestedMxcsr := $1F80;
  FillChar(Data.Destination, SizeOf(Data.Destination), $A5);
  FillChar(Data.Output, SizeOf(Data.Output), $CC);
  if (Name = 'vcvtps2pd') or (Name = 'vcvtdq2pd') then
  begin
    for I := 0 to 15 do
      if Name = 'vcvtps2pd' then Data.Right.Singles[I] := I - 8 + 0.5
      else Data.Right.SignedDWords[I] := I - 8;
    if Name = 'vcvtdq2pd' then
    begin
      Data.Right.SignedDWords[0] := Low(Integer);
      Data.Right.SignedDWords[1] := High(Integer);
    end;
  end
  else if ElementBytes(Name) = 4 then
    for I := 0 to 15 do
      if Name = 'vpxord' then
      begin
        Data.Left.DWords[I] := $A5A50000 or Cardinal(I);
        Data.Right.DWords[I] := $5A5A8000 or Cardinal(16 - I);
      end
      else
      begin
        Data.Left.Singles[I] := I - 8;
        Data.Right.Singles[I] := 7 - 2 * I;
      end
  else
    for I := 0 to 7 do
      if Name = 'vpxorq' then
      begin
        Data.Left.QWords[I] := UInt64($A5A5000055AA0000) or UInt64(I);
        Data.Right.QWords[I] := UInt64($5A5A8000AA550000) or UInt64(8 - I);
      end
      else
      begin
        Data.Left.Doubles[I] := I - 4;
        Data.Right.Doubles[I] := 3 - 2 * I;
      end;
end;

function ScalarVectorExpected(const Name: string; const Data: TEvexRuntimeContext; Bytes: Integer;
  const Options: TEvexOptions): TEvexRuntimeVector;
var
  I, J, Size: Integer;
begin
  Result := Default(TEvexRuntimeVector);
  Size := ElementBytes(Name);
  for I := 0 to Bytes div Size - 1 do
  begin
    if (Options.MaskID <> 0) and ((Data.Mask and (Cardinal(1) shl I)) = 0) then
    begin
      if not Options.Zeroing then Move(Data.Destination.Bytes[I * Size], Result.Bytes[I * Size], Size);
      Continue;
    end;
    J := I;
    if Options.Broadcast then J := 0;
    if Name = 'vaddps' then Result.Singles[I] := Data.Left.Singles[I] + Data.Right.Singles[J]
    else if Name = 'vaddpd' then Result.Doubles[I] := Data.Left.Doubles[I] + Data.Right.Doubles[J]
    else if Name = 'vpxord' then Result.DWords[I] := Data.Left.DWords[I] xor Data.Right.DWords[J]
    else if Name = 'vpxorq' then Result.QWords[I] := Data.Left.QWords[I] xor Data.Right.QWords[J]
    else if Name = 'vcvtps2pd' then Result.Doubles[I] := Data.Right.Singles[J]
    else if Name = 'vcvtdq2pd' then Result.Doubles[I] := Data.Right.SignedDWords[J]
    else if Size = 4 then
    begin
      Result.DWords[I] := Data.Right.DWords[J];
      if ((Name = 'vminps') and (Data.Left.Singles[I] < Data.Right.Singles[J])) or
        ((Name = 'vmaxps') and (Data.Left.Singles[I] > Data.Right.Singles[J])) then Result.DWords[I] := Data.Left.DWords[I];
    end
    else
    begin
      Result.QWords[I] := Data.Right.QWords[J];
      if ((Name = 'vminpd') and (Data.Left.Doubles[I] < Data.Right.Doubles[J])) or
        ((Name = 'vmaxpd') and (Data.Left.Doubles[I] > Data.Right.Doubles[J])) then Result.QWords[I] := Data.Left.QWords[I];
    end;
  end;
end;

procedure TEvexRuntimeTests.CheckContextLayout;
var
  Data: TEvexRuntimeContext;
  Base: NativeUInt;
begin
  Base := NativeUInt(@Data);
  Assert.AreEqual(Integer(8), Integer(SizeOf(Pointer)), 'Win64 only');
  Assert.AreEqual(Integer(64), Integer(SizeOf(TEvexRuntimeVector)));
  Assert.AreEqual(Integer(352), Integer(SizeOf(Data)));
  Assert.AreEqual(NativeUInt(0), NativeUInt(@Data.Left) - Base);
  Assert.AreEqual(NativeUInt(64), NativeUInt(@Data.Right) - Base);
  Assert.AreEqual(NativeUInt(128), NativeUInt(@Data.Destination) - Base);
  Assert.AreEqual(NativeUInt(192), NativeUInt(@Data.Indices) - Base);
  Assert.AreEqual(NativeUInt(256), NativeUInt(@Data.Output) - Base);
  Assert.AreEqual(NativeUInt(320), NativeUInt(@Data.Mask) - Base);
  Assert.AreEqual(NativeUInt(324), NativeUInt(@Data.MaskAfter) - Base);
  Assert.AreEqual(NativeUInt(328), NativeUInt(@Data.RequestedMxcsr) - Base);
  Assert.AreEqual(NativeUInt(332), NativeUInt(@Data.SavedMxcsr) - Base);
  Assert.AreEqual(NativeUInt(336), NativeUInt(@Data.ResultMxcsr) - Base);
  Assert.AreEqual(NativeUInt(340), NativeUInt(@Data.RestoredMxcsr) - Base);
  Assert.AreEqual(NativeUInt(344), NativeUInt(@Data.Memory) - Base);
end;

procedure TEvexRuntimeTests.CheckBytes(const Expected, Actual: array of Byte; const Name: string);
var
  I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)), Name + ' size');
  for I := 0 to High(Expected) do Assert.AreEqual(Byte(Expected[I]), Byte(Actual[I]), Name + ' byte ' + IntToStr(I));
end;

procedure TEvexRuntimeTests.CheckVector(const Expected, Actual: TEvexRuntimeVector; const Name: string);
begin
  CheckBytes(Expected.Bytes, Actual.Bytes, Name);
end;

procedure SkipRuntime(const Reason: string);
begin
  TDUnitX.CurrentRunner.Log(TLogLevel.Information, Reason);
  raise ETestIgnored.Create(Reason);
end;

procedure TEvexRuntimeTests.RequireRuntime(RequiresVL: Boolean);
var
  Required: TEvexExtensions;
begin
  if System.SysUtils.GetEnvironmentVariable('NATIVEASM_EVEX_RUNTIME') <> '1' then
    SkipRuntime('EVEX runtime disabled: set NATIVEASM_EVEX_RUNTIME=1 after CPU-gate acceptance');
  Required := [eeAVX512F];
  if RequiresVL then Include(Required, eeAVX512VL);
  if not TEvexCpuFeatures.Supports(Required) then
    SkipRuntime('EVEX runtime unavailable: CPU/OS state or required F/VL feature missing');
end;

procedure TEvexRuntimeTests.RunForm(FormIndex: Integer; var Data: TEvexRuntimeContext; const Options: TEvexOptions;
  Rounding: TEvexRoundingMode; Sae: Boolean; Disp: Integer; Scale: TX86Scale);
var
  B: TAsmBuilder;
  Code, SaveState, RestoreState: TExecutableCode;
  Body: TBytes;
  Operands: TArray<TX86Operand>;
  Before, After: Cardinal;
  Input: TEvexRuntimeContext;
  Name: string;
begin
  CheckContextLayout;
  RequireRuntime(TEvexInstructionDb.Form(FormIndex)^.RequiresVL);
  if not TEvexCpuFeatures.SupportsForm(FormIndex) then SkipRuntime('EVEX form not supported by current CPU/OS');
  Assert.IsTrue((Data.RequestedMxcsr and $1F80) = $1F80, 'Runtime fixture must mask all FP exceptions');
  Assert.IsTrue((Data.RequestedMxcsr and $FFFF0000) = 0, 'MXCSR reserved bits must be zero');
  Name := TEvexInstructionDb.SourceSignature(FormIndex);
  Operands := FormOperands(FormIndex, Disp, Scale);
  Assert.AreEqual(Integer(FormIndex), Integer(TEvexInstructionEncoder.SelectForm(
    TEvexInstructionDb.MnemonicName(TEvexInstructionDb.Form(FormIndex)^.MnemonicIndex), Operands, Options, Rounding, Sae)), Name);
  Body := TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options, Rounding, Sae);
  Input := Data;
  B := TAsmBuilder.New;
  Code := nil;
  SaveState := nil;
  RestoreState := nil;
  try
    B.EmitBytes(BuildSetup).EmitBytes(Body).EmitBytes(BuildFinish);
    Code := TExecutableCode.Create(B.Build);
    SaveState := TExecutableCode.Create(BuildMxcsrAccess(False));
    RestoreState := TExecutableCode.Create(BuildMxcsrAccess(True));
    Before := 0;
    SaveState.Run(UInt64(NativeUInt(@Before)));
    try
      Code.Run(UInt64(NativeUInt(@Data)));
    finally
      RestoreState.Run(UInt64(NativeUInt(@Before)));
    end;
    After := 0;
    SaveState.Run(UInt64(NativeUInt(@After)));
    Assert.AreEqual(Cardinal(Before), Cardinal(After), Name + ' caller MXCSR');
    Assert.AreEqual(Cardinal(Data.SavedMxcsr), Cardinal(Data.RestoredMxcsr), Name + ' kernel MXCSR');
    Assert.AreEqual(Cardinal(Input.RequestedMxcsr and $FFC0), Cardinal(Data.ResultMxcsr and $FFC0), Name + ' control bits');
    CheckVector(Input.Left, Data.Left, Name + ' left input');
    CheckVector(Input.Right, Data.Right, Name + ' right input');
    CheckVector(Input.Destination, Data.Destination, Name + ' destination seed');
    CheckVector(Input.Indices, Data.Indices, Name + ' index input');
    Assert.AreEqual(Cardinal(Input.Mask), Cardinal(Data.Mask), Name + ' input mask');
    Assert.AreEqual(NativeUInt(Input.Memory), NativeUInt(Data.Memory), Name + ' input pointer');
  finally
    RestoreState.Free;
    SaveState.Free;
    Code.Free;
    B.Free;
  end;
end;

procedure TEvexRuntimeTests.VectorCase(FormIndex: Integer; Mask: Cardinal; Zeroing, Unmasked, Guarded: Boolean; Disp: Integer);
var
  F: PEvexDbForm;
  Data: TEvexRuntimeContext;
  Expected: TEvexRuntimeVector;
  Options: TEvexOptions;
  Name: string;
  Window: TBytes;
  Guard: TGuardedRuntimeMemory;
  ReadBytes: Integer;
begin
  F := TEvexInstructionDb.Form(FormIndex);
  Name := TEvexInstructionDb.MnemonicName(F^.MnemonicIndex);
  InitializeVectorCase(Name, Data);
  Data.Mask := Mask;
  Options := FormOptions(FormIndex, Zeroing, Unmasked);
  Expected := ScalarVectorExpected(Name, Data, VectorBytes(F^.RegisterLength), Options);
  Guard := nil;
  try
    if F^.RmKind in [ermMemory, ermBroadcast] then
    begin
      ReadBytes := TX86MemoryOperand.Create(TX86Address.BaseDisp(TX86RegisterRef.Gp(2, xrw64)), F^.RmSize).SizeBytes;
      if Guarded then
      begin
        Assert.AreEqual(Integer(0), Integer(Disp), 'Guarded fixture displacement');
        Guard := TGuardedRuntimeMemory.Create;
        Data.Memory := Guard.At(Integer(Guard.PageSize) - ReadBytes);
        Move(Data.Right, Data.Memory^, ReadBytes);
      end
      else
      begin
        SetLength(Window, 32768);
        FillChar(Window[0], Length(Window), $D3);
        Assert.IsTrue((16384 + Disp >= 0) and (16384 + Disp <= Length(Window) - ReadBytes), 'Runtime memory window');
        Data.Memory := @Window[16384];
        Move(Data.Right, Window[16384 + Disp], ReadBytes);
      end;
    end;
    RunForm(FormIndex, Data, Options, erNone, False, Disp);
    CheckVector(Expected, Data.Output, TEvexInstructionDb.SourceSignature(FormIndex));
    Assert.AreEqual(Cardinal(Mask and $FFFF), Cardinal(Data.MaskAfter), Name + ' read-only mask');
    Assert.AreEqual(Cardinal($1F80), Cardinal(Data.ResultMxcsr), Name + ' exact arithmetic');
  finally
    Guard.Free;
  end;
end;

procedure TEvexRuntimeTests.VectorGroup(RequiresVL: Boolean; Kind: TEvexRmKind; Guarded: Boolean);
var
  I, Count: Integer;
  F: PEvexDbForm;
begin
  RequireRuntime(RequiresVL);
  Count := 0;
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    F := TEvexInstructionDb.Form(I);
    if (F^.TupleKind = etkFullMem) or (F^.RequiresVL <> RequiresVL) or not (F^.Layout in [eolRvm, eolRm]) or (F^.RmKind <> Kind) then Continue;
    VectorCase(I, $A55A, False, False, Guarded);
    VectorCase(I, $A55A, True, False, Guarded);
    Inc(Count);
  end;
  if RequiresVL then Assert.AreEqual(Integer(20), Integer(Count)) else Assert.AreEqual(Integer(10), Integer(Count));
end;

procedure TEvexRuntimeTests.VsibCase(FormIndex: Integer; Mask: Cardinal; Guarded, NullBase: Boolean; Disp: Integer);
var
  F: PEvexDbForm;
  Data: TEvexRuntimeContext;
  Expected: TEvexRuntimeVector;
  Memory, ExpectedMemory: TBytes;
  Guard: TGuardedRuntimeMemory;
  Base: Pointer;
  I, J, Index, Offset, ElementSize, IndexSize, Lanes, ScaleValue, BaseOffset, MemorySize: Integer;
  Scale: TX86Scale;
  Name: string;
begin
  F := TEvexInstructionDb.Form(FormIndex);
  Name := TEvexInstructionDb.SourceSignature(FormIndex);
  Data := Default(TEvexRuntimeContext);
  Data.RequestedMxcsr := $1F80;
  Data.Mask := Mask;
  for I := 0 to 63 do Data.Destination.Bytes[I] := Byte((I * 7 + 3) and $FF);
  if F^.RmSize = xms32 then ElementSize := 4 else ElementSize := 8;
  if F^.VsibIndexSize = xms32 then IndexSize := 4 else IndexSize := 8;
  Lanes := VectorBytes(F^.VectorLength) div ElementSize;
  if IndexSize > ElementSize then Lanes := VectorBytes(F^.VectorLength) div IndexSize;
  if ElementSize = 4 then Scale := xs4 else Scale := xs8;
  ScaleValue := ElementSize;
  Guard := nil;
  Base := nil;
  try
    if Guarded then
    begin
      Assert.AreEqual(Integer(0), Integer(Disp));
      Guard := TGuardedRuntimeMemory.Create;
      MemorySize := Integer(Guard.PageSize);
      BaseOffset := 512;
      Base := Guard.Base;
    end
    else
    begin
      MemorySize := 32768;
      BaseOffset := 16384;
      SetLength(Memory, MemorySize);
      Base := @Memory[0];
    end;
    SetLength(ExpectedMemory, MemorySize);
    for I := 0 to MemorySize - 1 do ExpectedMemory[I] := Byte((I * 29 + 17) and $FF);
    Move(ExpectedMemory[0], Base^, MemorySize);
    if not NullBase then Data.Memory := Pointer(NativeUInt(Base) + NativeUInt(BaseOffset));
    Expected := Default(TEvexRuntimeVector);
    if F^.Layout = eolScatter then Expected := Data.Destination;
    for I := 0 to Lanes - 1 do
    begin
      Index := I * 2 - 16;
      if Guarded and ((Mask and (Cardinal(1) shl I)) = 0) then Index := Integer(Guard.PageSize) div ScaleValue;
      if IndexSize = 4 then Data.Indices.SignedDWords[I] := Index else Data.Indices.SignedQWords[I] := Index;
      if (Mask and (Cardinal(1) shl I)) <> 0 then
      begin
        Assert.IsFalse(NullBase, 'Null base requires all-zero mask');
        Offset := BaseOffset + Index * ScaleValue + Disp;
        Assert.IsTrue((Offset >= 0) and (Offset + ElementSize <= MemorySize), 'Active VSIB address must be readable');
        if F^.Layout = eolGather then
          for J := 0 to ElementSize - 1 do Expected.Bytes[I * ElementSize + J] := ExpectedMemory[Offset + J]
        else
          for J := 0 to ElementSize - 1 do ExpectedMemory[Offset + J] := Data.Destination.Bytes[I * ElementSize + J];
      end
      else if F^.Layout = eolGather then Move(Data.Destination.Bytes[I * ElementSize], Expected.Bytes[I * ElementSize], ElementSize);
    end;
    RunForm(FormIndex, Data, FormOptions(FormIndex), erNone, False, Disp, Scale);
    CheckVector(Expected, Data.Output, Name);
    Assert.AreEqual(Cardinal(0), Cardinal(Data.MaskAfter), Name + ' completed mask');
    Assert.AreEqual(Cardinal($1F80), Cardinal(Data.ResultMxcsr), Name + ' MXCSR');
    Assert.IsTrue(CompareMem(Base, @ExpectedMemory[0], MemorySize), Name + ' full memory image / inactive lanes');
  finally
    Guard.Free;
  end;
end;

procedure TEvexRuntimeTests.VsibGroup(RequiresVL: Boolean; Layout: TEvexOperandLayout; Guarded: Boolean; NullBase: Boolean);
var
  I, Count: Integer;
  F: PEvexDbForm;
  Mask: Cardinal;
begin
  RequireRuntime(RequiresVL);
  Count := 0;
  Mask := $A55A;
  if NullBase then Mask := 0;
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    F := TEvexInstructionDb.Form(I);
    if (F^.RequiresVL <> RequiresVL) or (F^.Layout <> Layout) then Continue;
    VsibCase(I, Mask, Guarded, NullBase);
    Inc(Count);
  end;
  if RequiresVL then Assert.AreEqual(Integer(16), Integer(Count)) else Assert.AreEqual(Integer(8), Integer(Count));
end;

procedure TEvexRuntimeTests.ContextLayoutContract;
begin
  CheckContextLayout;
end;

procedure TEvexRuntimeTests.KernelWrapperGoldenBytes;
begin
  CheckBytes(CSetupGolden, BuildSetup, 'setup');
  CheckBytes(CFinishGolden, BuildFinish, 'finish');
  CheckBytes(CMxcsrSaveGolden, BuildMxcsrAccess(False), 'MXCSR save');
  CheckBytes(CMxcsrRestoreGolden, BuildMxcsrAccess(True), 'MXCSR restore');
end;

procedure TEvexRuntimeTests.FormSelectionCoverage;
var
  I, Count: Integer;
  Options: TEvexOptions;
  Operands: TArray<TX86Operand>;
  Name: string;
begin
  Count := 0;
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    Options := FormOptions(I);
    Operands := FormOperands(I, 0, xs4);
    Name := TEvexInstructionDb.MnemonicName(TEvexInstructionDb.Form(I)^.MnemonicIndex);
    Assert.AreEqual(Integer(I), Integer(TEvexInstructionEncoder.SelectForm(Name, Operands, Options)), Name);
    Assert.IsTrue(Length(TEvexInstructionEncoder.EncodeForm(I, Operands, Options)) > 0, Name);
    Inc(Count);
  end;
  Assert.AreEqual(Integer(210), Integer(Count));
end;

procedure TEvexRuntimeTests.FoundationRegisterSemantics;
begin
  VectorGroup(False, ermRegister);
end;

procedure TEvexRuntimeTests.FoundationMemorySemantics;
begin
  VectorGroup(False, ermMemory);
end;

procedure TEvexRuntimeTests.FoundationBroadcastSemantics;
begin
  VectorGroup(False, ermBroadcast);
end;

procedure TEvexRuntimeTests.VlRegisterSemantics;
begin
  VectorGroup(True, ermRegister);
end;

procedure TEvexRuntimeTests.VlMemorySemantics;
begin
  VectorGroup(True, ermMemory);
end;

procedure TEvexRuntimeTests.VlBroadcastSemantics;
begin
  VectorGroup(True, ermBroadcast);
end;

procedure TEvexRuntimeTests.FoundationGatherSemantics;
begin
  VsibGroup(False, eolGather);
end;

procedure TEvexRuntimeTests.FoundationScatterSemantics;
begin
  VsibGroup(False, eolScatter);
end;

procedure TEvexRuntimeTests.VlGatherSemantics;
begin
  VsibGroup(True, eolGather);
end;

procedure TEvexRuntimeTests.VlScatterSemantics;
begin
  VsibGroup(True, eolScatter);
end;

procedure TEvexRuntimeTests.ZeroMaskMergeAndZeroing;
var
  I: Integer;
  F: PEvexDbForm;
begin
  RequireRuntime(False);
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    F := TEvexInstructionDb.Form(I);
    if (F^.TupleKind = etkFullMem) or F^.RequiresVL or not (F^.Layout in [eolRvm, eolRm]) then Continue;
    VectorCase(I, 0, False, False, False);
    VectorCase(I, 0, True, False, False);
  end;
end;

procedure TEvexRuntimeTests.NoMaskIgnoresK1;
var
  I: Integer;
  F: PEvexDbForm;
begin
  RequireRuntime(False);
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    F := TEvexInstructionDb.Form(I);
    if (F^.TupleKind = etkFullMem) or F^.RequiresVL or not (F^.Layout in [eolRvm, eolRm]) then Continue;
    VectorCase(I, 0, False, True, False);
  end;
end;

procedure TEvexRuntimeTests.RoundingCases(IsDouble: Boolean);
var
  Data: TEvexRuntimeContext;
  Expected: TEvexRuntimeVector;
  Options: TEvexOptions;
  Operands: TArray<TX86Operand>;
  Mode: TEvexRoundingMode;
  I, Rc, F, Lanes, EffectiveRc: Integer;
  Name: string;
  Negative, Away: Boolean;
begin
  RequireRuntime(False);
  if IsDouble then
  begin
    Name := 'vaddpd';
    Lanes := 8;
  end
  else
  begin
    Name := 'vaddps';
    Lanes := 16;
  end;
  Options := Default(TEvexOptions);
  Options.MaskID := 1;
  Options.Zeroing := True;
  Operands := TArray<TX86Operand>.Create(VectorOperand(0, dbvl512), VectorOperand(1, dbvl512), VectorOperand(2, dbvl512));
  F := TEvexInstructionEncoder.SelectForm(Name, Operands, Options);
  Assert.IsTrue(F >= 0);
  for Mode := erNone to erTruncate do
    for Rc := 0 to 3 do
    begin
      Data := Default(TEvexRuntimeContext);
      Data.Mask := $A55A;
      Data.RequestedMxcsr := $1F81 or (Cardinal(Rc) shl 13);
      Expected := Default(TEvexRuntimeVector);
      if Mode = erNone then EffectiveRc := Rc else EffectiveRc := Ord(Mode) - 1;
      for I := 0 to Lanes - 1 do
      begin
        Negative := (I and 2) <> 0;
        Away := ((EffectiveRc = 1) and Negative) or ((EffectiveRc = 2) and not Negative);
        if IsDouble then
        begin
          Data.Left.QWords[I] := UInt64($3FF0000000000000);
          Data.Right.QWords[I] := UInt64($3CA0000000000000);
          if Negative then
          begin
            Data.Left.QWords[I] := Data.Left.QWords[I] or UInt64($8000000000000000);
            Data.Right.QWords[I] := Data.Right.QWords[I] or UInt64($8000000000000000);
          end;
          if (Data.Mask and (Cardinal(1) shl I)) <> 0 then
          begin
            Expected.QWords[I] := Data.Left.QWords[I];
            if Away then Inc(Expected.QWords[I]);
          end;
        end
        else
        begin
          Data.Left.DWords[I] := $3F800000;
          Data.Right.DWords[I] := $33800000;
          if Negative then
          begin
            Data.Left.DWords[I] := Data.Left.DWords[I] or $80000000;
            Data.Right.DWords[I] := Data.Right.DWords[I] or $80000000;
          end;
          if (Data.Mask and (Cardinal(1) shl I)) <> 0 then
          begin
            Expected.DWords[I] := Data.Left.DWords[I];
            if Away then Inc(Expected.DWords[I]);
          end;
        end;
      end;
      RunForm(F, Data, Options, Mode);
      CheckVector(Expected, Data.Output, Name + ' mode ' + IntToStr(Ord(Mode)) + ' MXCSR RC ' + IntToStr(Rc));
      if Mode = erNone then Assert.AreEqual(Cardinal(Data.RequestedMxcsr or $20), Cardinal(Data.ResultMxcsr), 'precision positive control')
      else Assert.AreEqual(Cardinal(Data.RequestedMxcsr), Cardinal(Data.ResultMxcsr), 'ER implies SAE and preserves sticky flags');
    end;
end;

procedure TEvexRuntimeTests.SingleEmbeddedRounding;
begin
  RoundingCases(False);
end;

procedure TEvexRuntimeTests.DoubleEmbeddedRounding;
begin
  RoundingCases(True);
end;

procedure TEvexRuntimeTests.StandaloneSaeMinMax;
const
  Names: array[0..3] of string = ('vminps', 'vminpd', 'vmaxps', 'vmaxpd');
var
  N, I, F, Pass: Integer;
  Data: TEvexRuntimeContext;
  Expected: TEvexRuntimeVector;
  Options: TEvexOptions;
  Operands: TArray<TX86Operand>;
begin
  RequireRuntime(False);
  Options := Default(TEvexOptions);
  Operands := TArray<TX86Operand>.Create(VectorOperand(0, dbvl512), VectorOperand(1, dbvl512), VectorOperand(2, dbvl512));
  for N := 0 to High(Names) do
  begin
    F := TEvexInstructionEncoder.SelectForm(Names[N], Operands, Options);
    Assert.IsTrue(F >= 0);
    for Pass := 0 to 1 do
    begin
      Data := Default(TEvexRuntimeContext);
      Data.RequestedMxcsr := $1F84;
      Expected := Default(TEvexRuntimeVector);
      if ElementBytes(Names[N]) = 4 then
        for I := 0 to 15 do
        begin
          Data.Left.DWords[I] := $7F800001;
          Data.Right.DWords[I] := $40000000;
          Expected.DWords[I] := $40000000;
        end
      else
        for I := 0 to 7 do
        begin
          Data.Left.QWords[I] := UInt64($7FF0000000000001);
          Data.Right.QWords[I] := UInt64($4000000000000000);
          Expected.QWords[I] := UInt64($4000000000000000);
        end;
      RunForm(F, Data, Options, erNone, Pass = 1);
      CheckVector(Expected, Data.Output, Names[N] + ' sNaN source1');
      if Pass = 0 then Assert.AreEqual(Cardinal($1F85), Cardinal(Data.ResultMxcsr), 'invalid positive control')
      else Assert.AreEqual(Cardinal($1F84), Cardinal(Data.ResultMxcsr), 'SAE suppresses invalid, retains divide-by-zero sticky flag');
    end;
  end;
end;

procedure TEvexRuntimeTests.StandaloneSaeConversion;
var
  Data: TEvexRuntimeContext;
  Expected: TEvexRuntimeVector;
  Options: TEvexOptions;
  F, I, Pass: Integer;
begin
  RequireRuntime(False);
  Options := Default(TEvexOptions);
  F := TEvexInstructionEncoder.SelectForm('vcvtps2pd', [VectorOperand(0, dbvl512), VectorOperand(2, dbvl256)], Options);
  Assert.IsTrue(F >= 0);
  for Pass := 0 to 1 do
  begin
    Data := Default(TEvexRuntimeContext);
    Data.RequestedMxcsr := $1F84;
    Expected := Default(TEvexRuntimeVector);
    for I := 0 to 7 do
    begin
      Data.Right.DWords[I] := $7F800001;
      Expected.QWords[I] := UInt64($7FF8000020000000);
    end;
    RunForm(F, Data, Options, erNone, Pass = 1);
    CheckVector(Expected, Data.Output, 'vcvtps2pd sNaN quieting and payload');
    if Pass = 0 then Assert.AreEqual(Cardinal($1F85), Cardinal(Data.ResultMxcsr), 'conversion invalid positive control')
    else Assert.AreEqual(Cardinal($1F84), Cardinal(Data.ResultMxcsr), 'conversion SAE');
  end;
end;

procedure TEvexRuntimeTests.MinMaxSignedZero;
const
  Names: array[0..3] of string = ('vminps', 'vminpd', 'vmaxps', 'vmaxpd');
var
  N, I, F: Integer;
  Data: TEvexRuntimeContext;
  Expected: TEvexRuntimeVector;
  Options: TEvexOptions;
begin
  RequireRuntime(False);
  Options := Default(TEvexOptions);
  for N := 0 to High(Names) do
  begin
    F := TEvexInstructionEncoder.SelectForm(Names[N], [VectorOperand(0, dbvl512), VectorOperand(1, dbvl512), VectorOperand(2, dbvl512)], Options);
    Assert.IsTrue(F >= 0);
    Data := Default(TEvexRuntimeContext);
    Data.RequestedMxcsr := $1F80;
    Expected := Default(TEvexRuntimeVector);
    if ElementBytes(Names[N]) = 4 then
      for I := 0 to 15 do
      begin
        if (I and 1) = 0 then Data.Left.DWords[I] := $80000000 else Data.Right.DWords[I] := $80000000;
        Expected.DWords[I] := Data.Right.DWords[I];
      end
    else
      for I := 0 to 7 do
      begin
        if (I and 1) = 0 then Data.Left.QWords[I] := UInt64($8000000000000000) else Data.Right.QWords[I] := UInt64($8000000000000000);
        Expected.QWords[I] := Data.Right.QWords[I];
      end;
    RunForm(F, Data, Options);
    CheckVector(Expected, Data.Output, Names[N] + ' source2 signed zero');
    Assert.AreEqual(Cardinal($1F80), Cardinal(Data.ResultMxcsr));
  end;
end;

procedure TEvexRuntimeTests.GuardedFoundationMemoryFootprints;
begin
  VectorGroup(False, ermMemory, True);
  VectorGroup(False, ermBroadcast, True);
end;

procedure TEvexRuntimeTests.GuardedVlMemoryFootprints;
begin
  VectorGroup(True, ermMemory, True);
  VectorGroup(True, ermBroadcast, True);
end;

procedure TEvexRuntimeTests.GatherMaskedGuardPage;
begin
  VsibGroup(False, eolGather, True);
end;

procedure TEvexRuntimeTests.ScatterMaskedGuardPage;
begin
  VsibGroup(False, eolScatter, True);
end;

procedure TEvexRuntimeTests.GatherZeroMaskNullBase;
begin
  VsibGroup(False, eolGather, False, True);
end;

procedure TEvexRuntimeTests.ScatterZeroMaskNullBase;
begin
  VsibGroup(False, eolScatter, False, True);
end;

procedure TEvexRuntimeTests.CompressedDisplacementSemantics;
var
  I, J, Scale, Disp: Integer;
  F: PEvexDbForm;
begin
  RequireRuntime(False);
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    F := TEvexInstructionDb.Form(I);
    if (F^.TupleKind = etkFullMem) or F^.RequiresVL or (F^.RmKind = ermRegister) then Continue;
    Scale := F^.TupleScale;
    for J := 0 to 5 do
    begin
      case J of
        0: Disp := -128 * Scale;
        1: Disp := 127 * Scale;
        2: Disp := -129 * Scale;
        3: Disp := 128 * Scale;
        4: Disp := Scale + 1;
      else
        Disp := -Scale - 1;
      end;
      if F^.RmKind = ermVsib then VsibCase(I, $A55A, False, False, Disp)
      else VectorCase(I, $A55A, False, False, False, Disp);
    end;
  end;
end;

procedure TEvexRuntimeTests.MoveCase(FormIndex: Integer; Mask: Cardinal; Zeroing, Unmasked: Boolean; MemoryMode, Disp: Integer);
var
  F: PEvexDbForm;
  Data: TEvexRuntimeContext;
  Expected: TEvexRuntimeVector;
  ExpectedMemory: TBytes;
  Guard: TGuardedRuntimeMemory;
  Name: string;
  Options: TEvexOptions;
  I, J, Size, Width, Offset: Integer;
  Store, Unaligned, Active: Boolean;
begin
  F := TEvexInstructionDb.Form(FormIndex);
  RequireRuntime(F^.RequiresVL);
  Assert.AreEqual(Integer(Ord(etkFullMem)), Integer(Ord(F^.TupleKind)));
  Name := TEvexInstructionDb.MnemonicName(F^.MnemonicIndex);
  Store := F^.Layout = eolMr;
  Unaligned := (Name = 'vmovups') or (Name = 'vmovupd') or (Name = 'vmovdqu32') or (Name = 'vmovdqu64');
  Width := VectorBytes(F^.RegisterLength);
  if F^.W = dbw1 then Size := 8 else Size := 4;
  Data := Default(TEvexRuntimeContext);
  Data.Mask := Mask;
  Data.RequestedMxcsr := $1F85;
  for I := 0 to 63 do
  begin
    Data.Right.Bytes[I] := Byte((I * 29 + 17) and $FF);
    Data.Destination.Bytes[I] := Byte((I * 7 + 3) and $FF);
  end;
  Data.Right.DWords[0] := $7F800001;
  Data.Right.QWords[1] := UInt64($7FF0000000000001);
  Data.Destination.DWords[0] := $80000000;
  Options := FormOptions(FormIndex, Zeroing, Unmasked);
  Expected := Default(TEvexRuntimeVector);
  if Store then Expected := Data.Destination;
  Guard := nil;
  Offset := 0;
  try
    if F^.RmKind = ermMemory then
    begin
      Guard := TGuardedRuntimeMemory.Create;
      SetLength(ExpectedMemory, Guard.PageSize);
      FillChar(ExpectedMemory[0], Length(ExpectedMemory), $D3);
      case MemoryMode of
        0: begin Offset := 512; if Unaligned then Inc(Offset); end;
        1: Offset := Integer(Guard.PageSize) - Width;
        2:
          begin
            Assert.IsTrue(Unaligned, 'Partial guard requires an unaligned form');
            Assert.AreEqual(Cardinal(1), Cardinal(Mask));
            Offset := Integer(Guard.PageSize) - Size;
          end;
        3:
          begin
            Assert.AreEqual(Cardinal(0), Cardinal(Mask));
            Assert.IsFalse(Unmasked);
            Assert.AreEqual(Integer(0), Integer(Disp));
          end;
      else
        raise EArgumentOutOfRangeException.Create('Move memory mode');
      end;
      if MemoryMode <> 3 then
      begin
        if not Unaligned then Assert.AreEqual(NativeUInt(0), (NativeUInt(Guard.Base) + NativeUInt(Offset)) mod NativeUInt(Width), 'Aligned move address');
        Data.Memory := Pointer(NativeInt(Guard.Base) + NativeInt(Offset) - NativeInt(Disp));
        if not Store then
          for I := 0 to Width - 1 do
            if Offset + I < Length(ExpectedMemory) then ExpectedMemory[Offset + I] := Data.Right.Bytes[I];
      end;
      Move(ExpectedMemory[0], Guard.Base^, Length(ExpectedMemory));
    end;
    for I := 0 to Width div Size - 1 do
    begin
      Active := Unmasked or ((Mask and (Cardinal(1) shl I)) <> 0);
      if Store then
      begin
        if Active then
        begin
          Assert.IsTrue((MemoryMode <> 3) and (Offset + (I + 1) * Size <= Length(ExpectedMemory)), 'Active store lane must be writable');
          for J := 0 to Size - 1 do ExpectedMemory[Offset + I * Size + J] := Data.Destination.Bytes[I * Size + J];
        end;
      end
      else if Active then
      begin
        if F^.RmKind = ermMemory then Assert.IsTrue((MemoryMode <> 3) and (Offset + (I + 1) * Size <= Length(ExpectedMemory)), 'Active load lane must be readable');
        Move(Data.Right.Bytes[I * Size], Expected.Bytes[I * Size], Size);
      end
      else if not Zeroing then Move(Data.Destination.Bytes[I * Size], Expected.Bytes[I * Size], Size);
    end;
    RunForm(FormIndex, Data, Options, erNone, False, Disp);
    CheckVector(Expected, Data.Output, Name);
    Assert.AreEqual(Cardinal(Mask and $FFFF), Cardinal(Data.MaskAfter), Name + ' read-only mask');
    Assert.AreEqual(Cardinal($1F85), Cardinal(Data.ResultMxcsr), Name + ' raw-bit move leaves MXCSR unchanged');
    if Guard <> nil then Assert.IsTrue(CompareMem(Guard.Base, @ExpectedMemory[0], Length(ExpectedMemory)), Name + ' full memory image');
  finally
    Guard.Free;
  end;
end;

procedure TEvexRuntimeTests.MoveGroup(RequiresVL: Boolean; Kind: TEvexRmKind; Store: Boolean);
var
  I, Count: Integer;
  F: PEvexDbForm;
begin
  RequireRuntime(RequiresVL);
  Count := 0;
  for I := 138 to 209 do
  begin
    F := TEvexInstructionDb.Form(I);
    if (F^.RequiresVL <> RequiresVL) or (F^.RmKind <> Kind) or ((F^.Layout = eolMr) <> Store) then Continue;
    MoveCase(I, $A55A, False, False);
    MoveCase(I, 0, False, False);
    MoveCase(I, 0, False, True);
    MoveCase(I, $FFFF, False, False);
    if not Store then
    begin
      MoveCase(I, $A55A, True, False);
      MoveCase(I, 0, True, False);
    end;
    Inc(Count);
  end;
  if RequiresVL then Assert.AreEqual(Integer(16), Integer(Count)) else Assert.AreEqual(Integer(8), Integer(Count));
end;

procedure TEvexRuntimeTests.FoundationMoveRegisterSemantics;
begin
  MoveGroup(False, ermRegister, False);
end;

procedure TEvexRuntimeTests.FoundationMoveLoadSemantics;
begin
  MoveGroup(False, ermMemory, False);
end;

procedure TEvexRuntimeTests.FoundationMoveStoreSemantics;
begin
  MoveGroup(False, ermMemory, True);
end;

procedure TEvexRuntimeTests.VlMoveRegisterSemantics;
begin
  MoveGroup(True, ermRegister, False);
end;

procedure TEvexRuntimeTests.VlMoveLoadSemantics;
begin
  MoveGroup(True, ermMemory, False);
end;

procedure TEvexRuntimeTests.VlMoveStoreSemantics;
begin
  MoveGroup(True, ermMemory, True);
end;

procedure TEvexRuntimeTests.MoveGuardedMemoryFootprints;
var
  I: Integer;
begin
  RequireRuntime(True);
  for I := 138 to 209 do
  begin
    if TEvexInstructionDb.Form(I)^.RmKind <> ermMemory then Continue;
    MoveCase(I, $FFFF, False, False, 1);
    MoveCase(I, $A55A, False, False, 1);
  end;
end;

procedure TEvexRuntimeTests.MoveMaskedGuardPage;
var
  I: Integer;
  F: PEvexDbForm;
begin
  RequireRuntime(True);
  for I := 138 to 209 do
  begin
    F := TEvexInstructionDb.Form(I);
    if (F^.RmKind <> ermMemory) or not (F^.MnemonicIndex in [28, 29, 32, 33]) then Continue;
    MoveCase(I, 1, False, False, 2);
    if F^.Layout <> eolMr then MoveCase(I, 1, True, False, 2);
  end;
end;

procedure TEvexRuntimeTests.MoveZeroMaskNullBase;
var
  I: Integer;
  F: PEvexDbForm;
begin
  RequireRuntime(True);
  for I := 138 to 209 do
  begin
    F := TEvexInstructionDb.Form(I);
    if F^.RmKind <> ermMemory then Continue;
    MoveCase(I, 0, False, False, 3);
    if F^.Layout <> eolMr then MoveCase(I, 0, True, False, 3);
  end;
end;

procedure TEvexRuntimeTests.MoveCompressedDisplacements;
var
  I, J, N, Disp: Integer;
  F: PEvexDbForm;
begin
  RequireRuntime(True);
  for I := 138 to 209 do
  begin
    F := TEvexInstructionDb.Form(I);
    if F^.RmKind <> ermMemory then Continue;
    N := F^.TupleScale;
    for J := 0 to 5 do
    begin
      case J of
        0: Disp := -128 * N;
        1: Disp := 127 * N;
        2: Disp := -129 * N;
        3: Disp := 128 * N;
        4: Disp := N + 1;
      else
        Disp := -N - 1;
      end;
      MoveCase(I, $A55A, False, False, 0, Disp);
    end;
  end;
end;

initialization
  TDUnitX.RegisterTestFixture(TEvexRuntimeTests);

end.
