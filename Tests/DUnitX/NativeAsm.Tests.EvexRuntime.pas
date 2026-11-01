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
    procedure ArithmeticRoundingCases(const Name: string);
    procedure ArithmeticExceptionCases(const Name: string; DivideByZero: Boolean);
    procedure MoveCase(FormIndex: Integer; Mask: Cardinal; Zeroing, Unmasked: Boolean; MemoryMode: Integer = 0; Disp: Integer = 0);
    procedure MoveGroup(RequiresVL: Boolean; Kind: TEvexRmKind; Store: Boolean);
    procedure IntegerCase(FormIndex: Integer; Mask: Cardinal; Zeroing, Unmasked: Boolean;
      Rotation, RoundingControl, MemoryMode: Integer);
    procedure FmaCase(FormIndex, Pattern: Integer; Mask: Cardinal; Zeroing, Unmasked: Boolean;
      RoundingControl, MemoryMode: Integer; Rounding: TEvexRoundingMode = erNone; Disp: Integer = 0);
    procedure PermutationCase(FormIndex, Pattern: Integer; Mask: Cardinal; Zeroing, Unmasked: Boolean;
      RoundingControl, MemoryMode: Integer; Disp: Integer = 0);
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
    [Test] procedure MultiplyEmbeddedRounding;
    [Test] procedure SubtractEmbeddedRounding;
    [Test] procedure DivideEmbeddedRounding;
    [Test] procedure ArithmeticInvalidExceptions;
    [Test] procedure DivisionByZeroExceptions;
    [Test] procedure IntegerScalarOracleContract;
    [Test] procedure IntegerWraparoundAllForms;
    [Test] procedure IntegerMxcsrPreservation;
    [Test] procedure IntegerMaskedGuardPage;
    [Test] procedure IntegerZeroMaskNullBase;
    [Test] procedure IntegerFamilyScalarOracleContract;
    [Test] procedure IntegerFamilyAllForms;
    [Test] procedure IntegerFamilyMxcsrPreservation;
    [Test] procedure IntegerFamilyMaskedGuardPage;
    [Test] procedure IntegerFamilyZeroMaskNullBase;
    [Test] procedure FmaOracleContract;
    [Test] procedure FmaAllForms;
    [Test] procedure FmaMaskAndMxcsr;
    [Test] procedure FmaEmbeddedRounding;
    [Test] procedure FmaMaskedGuardPage;
    [Test] procedure FmaZeroMaskNullBase;
    [Test] procedure FmaCompressedDisplacements;
    [Test] procedure PermutationOracleContract;
    [Test] procedure PermutationAllForms;
    [Test] procedure PermutationMaskAndMxcsr;
    [Test] procedure PermutationGuardedMemory;
    [Test] procedure PermutationMemoryFaultContract;
    [Test] procedure PermutationCompressedDisplacements;
  end;

implementation

uses
  Winapi.Windows,
  NativeAsm.Types,
  NativeAsm.Builder,
  NativeAsm.Extensions,
  NativeAsm.Simd.Types,
  NativeAsm.Avx,
  NativeAsm.Evex.Cpu;

{$I NativeAsm.Tests.EvexFma.RuntimeData.inc}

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
    eolScatter, eolMr, eolRr: Result := TArray<TX86Operand>.Create(Rm, VectorOperand(0, F^.RegisterLength));
    eolRmi, eolVmi: Result := TArray<TX86Operand>.Create(VectorOperand(0, F^.RegisterLength), Rm, TX86Operand.ImmOp(27));
    eolRvmi: Result := TArray<TX86Operand>.Create(VectorOperand(0, F^.RegisterLength), VectorOperand(1, F^.VectorLength), Rm, TX86Operand.ImmOp(27));
    eolMri: Result := TArray<TX86Operand>.Create(Rm, VectorOperand(1, F^.RegisterLength), TX86Operand.ImmOp(27));
    eolKvm: Result := TArray<TX86Operand>.Create(TX86Operand.RegOp(TX86RegisterRef.Mask(0)), VectorOperand(1, F^.VectorLength), Rm);
    eolKvmi: Result := TArray<TX86Operand>.Create(TX86Operand.RegOp(TX86RegisterRef.Mask(0)), VectorOperand(1, F^.VectorLength), Rm, TX86Operand.ImmOp(27));
    eolKrm: Result := TArray<TX86Operand>.Create(TX86Operand.RegOp(TX86RegisterRef.Mask(0)), VectorOperand(2, F^.VectorLength));
    eolM2v: Result := TArray<TX86Operand>.Create(VectorOperand(0, F^.VectorLength), TX86Operand.RegOp(TX86RegisterRef.Mask(2)));
  else
    raise EArgumentOutOfRangeException.Create('Runtime operand layout');
  end;
end;

function FormOptions(FormIndex: Integer; Zeroing: Boolean = False; Unmasked: Boolean = False): TEvexOptions;
begin
  Result := Default(TEvexOptions);
  if not Unmasked and not (TEvexInstructionDb.Form(FormIndex)^.Layout in [eolKrm, eolM2v]) then Result.MaskID := 1;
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

function IsIntegerArithmetic(const Name: string): Boolean;
begin
  Result := (Name = 'vpaddd') or (Name = 'vpaddq') or (Name = 'vpsubd') or (Name = 'vpsubq');
end;

procedure InitializeIntegerOperands(out Left, Right: TEvexRuntimeVector; Size, Rotation: Integer);
const
  LeftD: array[0..7] of Cardinal = ($FFFFFFFF, $7FFFFFFF, $80000000, 0, $12345678, $FFFFFF00, $FFFFFFFF, $00010000);
  RightD: array[0..7] of Cardinal = (1, 1, 1, 1, $FEDCBA98, $00000100, $FFFFFFFF, $00010001);
  LeftQ: array[0..7] of UInt64 = (UInt64($FFFFFFFFFFFFFFFF), UInt64($7FFFFFFFFFFFFFFF), UInt64($8000000000000000), 0,
    UInt64($0123456789ABCDEF), UInt64($FFFFFFFF00000000), UInt64($FFFFFFFFFFFFFFFF), UInt64($0000000100000000));
  RightQ: array[0..7] of UInt64 = (1, 1, 1, 1, UInt64($FEDCBA9876543210), UInt64($0000000100000000),
    UInt64($FFFFFFFFFFFFFFFF), UInt64($0000000100000001));
var
  I, J: Integer;
begin
  Left := Default(TEvexRuntimeVector);
  Right := Default(TEvexRuntimeVector);
  for I := 0 to 64 div Size - 1 do
  begin
    J := (I + Rotation) mod 8;
    if Size = 4 then
    begin
      Left.DWords[I] := LeftD[J];
      Right.DWords[I] := RightD[J];
    end
    else
    begin
      Left.QWords[I] := LeftQ[J];
      Right.QWords[I] := RightQ[J];
    end;
  end;
end;

procedure IntegerElementExpected(var Output: TEvexRuntimeVector; const Left, Right: TEvexRuntimeVector;
  LeftOffset, RightOffset, Size: Integer; Subtract: Boolean);
var
  I, Value, Carry: Integer;
begin
  Carry := 0;
  for I := 0 to Size - 1 do
  begin
    if Subtract then
    begin
      Value := Integer(Left.Bytes[LeftOffset + I]) - Integer(Right.Bytes[RightOffset + I]) - Carry;
      Carry := Ord(Value < 0);
      if Value < 0 then Inc(Value, 256);
    end
    else
    begin
      Value := Integer(Left.Bytes[LeftOffset + I]) + Integer(Right.Bytes[RightOffset + I]) + Carry;
      Carry := Value shr 8;
    end;
    Output.Bytes[LeftOffset + I] := Byte(Value and $FF);
  end;
end;

function IsIntegerFamily(const Name: string): Boolean;
const
  Names: array[0..26] of string = ('vpandd', 'vpandq', 'vpandnd', 'vpandnq', 'vpord', 'vporq', 'vpminsd', 'vpminsq', 'vpminud', 'vpminuq', 'vpmaxsd', 'vpmaxsq', 'vpmaxud', 'vpmaxuq', 'vpsllvd', 'vpsllvq', 'vpsrlvd', 'vpsrlvq', 'vpsravd', 'vpsravq', 'vprolvd', 'vprolvq', 'vprorvd', 'vprorvq', 'vpmulld', 'vpmuldq', 'vpmuludq');
var
  I: Integer;
begin
  for I := 0 to High(Names) do if Name = Names[I] then Exit(True);
  Result := False;
end;

procedure InitializeIntegerFamilyOperands(out Left, Right: TEvexRuntimeVector; Size, Rotation: Integer);
const
  LeftD: array[0..15] of Cardinal = ($00000000, $FFFFFFFF, $80000000, $7FFFFFFF, $AAAAAAAA, $55555555, $01234567, $FEDCBA98, $00010000, $FFFF0000, $80000001, $7FFFFFFE, $00000001, $FFFFFFFE, $80000000, $FFFFFFFF);
  RightD: array[0..15] of Cardinal = ($00000000, $00000001, $0000001F, $00000020, $00000021, $0000003F, $00000040, $00000041, $0000007F, $00000080, $FFFFFFFF, $80000000, $7FFFFFFF, $FFFF0001, $55555555, $AAAAAAAA);
  LeftQ: array[0..15] of UInt64 = (UInt64($0000000000000000), UInt64($FFFFFFFFFFFFFFFF), UInt64($8000000000000000), UInt64($7FFFFFFFFFFFFFFF), UInt64($AAAAAAAAAAAAAAAA), UInt64($5555555555555555), UInt64($0123456789ABCDEF), UInt64($FEDCBA9876543210), UInt64($00000000FFFFFFFF), UInt64($FFFFFFFF00000000), UInt64($1234567880000000), UInt64($9ABCDEF07FFFFFFF), UInt64($0000000000000001), UInt64($FFFFFFFFFFFFFFFE), UInt64($8000000080000001), UInt64($FFFFFFFFFFFFFFFF));
  RightQ: array[0..15] of UInt64 = (UInt64($0000000000000000), UInt64($0000000000000001), UInt64($000000000000003F), UInt64($0000000000000040), UInt64($0000000000000041), UInt64($000000000000001F), UInt64($0000000000000020), UInt64($0000000000000021), UInt64($000000000000007F), UInt64($0000000000000080), UInt64($0000000100000000), UInt64($8000000000000000), UInt64($7FFFFFFFFFFFFFFF), UInt64($FFFFFFFF80000000), UInt64($0000000080000001), UInt64($12345678FFFFFFFF));
var
  I, J: Integer;
begin
  Left := Default(TEvexRuntimeVector);
  Right := Default(TEvexRuntimeVector);
  for I := 0 to 64 div Size - 1 do
  begin
    J := (I + Rotation) mod 16;
    if Size = 4 then
    begin
      Left.DWords[I] := LeftD[J];
      Right.DWords[I] := RightD[J];
    end
    else
    begin
      Left.QWords[I] := LeftQ[J];
      Right.QWords[I] := RightQ[J];
    end;
  end;
end;

procedure IntegerFamilyElementExpected(const Name: string; var Output: TEvexRuntimeVector;
  const Left, Right: TEvexRuntimeVector; LeftOffset, RightOffset, Size: Integer);
var
  A, B, Value, BitMask, SignBit, X, Y: UInt64;
  SignedA, SignedB, Product: Int64;
  Bits, Count: Integer;
begin
  if Size = 4 then
  begin
    A := Left.DWords[LeftOffset div 4];
    B := Right.DWords[RightOffset div 4];
    BitMask := $FFFFFFFF;
  end
  else
  begin
    A := Left.QWords[LeftOffset div 8];
    B := Right.QWords[RightOffset div 8];
    BitMask := High(UInt64);
  end;
  Bits := Size * 8;
  SignBit := UInt64(1) shl (Bits - 1);
  if Pos('vpandn', Name) = 1 then Value := (not A) and B
  else if Pos('vpand', Name) = 1 then Value := A and B
  else if Pos('vpor', Name) = 1 then Value := A or B
  else if (Pos('vpmin', Name) = 1) or (Pos('vpmax', Name) = 1) then
  begin
    X := A;
    Y := B;
    if Name[6] = 's' then
    begin
      X := X xor SignBit;
      Y := Y xor SignBit;
    end;
    Value := B;
    if ((Pos('vpmin', Name) = 1) and (X < Y)) or ((Pos('vpmax', Name) = 1) and (X > Y)) then Value := A;
  end
  else if (Pos('vpsllv', Name) = 1) or (Pos('vpsrlv', Name) = 1) then
  begin
    Value := 0;
    if B < UInt64(Bits) then
      if Pos('vpsllv', Name) = 1 then Value := A shl Integer(B) else Value := A shr Integer(B);
  end
  else if Pos('vpsrav', Name) = 1 then
  begin
    if B >= UInt64(Bits) then
    begin
      Value := 0;
      if (A and SignBit) <> 0 then Value := BitMask;
    end
    else
    begin
      Count := Integer(B);
      Value := A shr Count;
      if (Count <> 0) and ((A and SignBit) <> 0) then Value := Value or (BitMask shl (Bits - Count));
    end;
  end
  else if (Pos('vprolv', Name) = 1) or (Pos('vprorv', Name) = 1) then
  begin
    Count := Integer(B and UInt64(Bits - 1));
    Value := A;
    if Count <> 0 then
      if Pos('vprolv', Name) = 1 then Value := (A shl Count) or (A shr (Bits - Count))
      else Value := (A shr Count) or (A shl (Bits - Count));
  end
  else if (Name = 'vpmulld') or (Name = 'vpmuludq') then Value := (A and $FFFFFFFF) * (B and $FFFFFFFF)
  else if Name = 'vpmuldq' then
  begin
    SignedA := Int64(A and $FFFFFFFF);
    SignedB := Int64(B and $FFFFFFFF);
    if (SignedA and $80000000) <> 0 then Dec(SignedA, Int64($100000000));
    if (SignedB and $80000000) <> 0 then Dec(SignedB, Int64($100000000));
    Product := SignedA * SignedB;
    Move(Product, Value, SizeOf(Value));
  end
  else raise EArgumentException.Create('No integer family oracle for ' + Name);
  if Size = 4 then Output.DWords[LeftOffset div 4] := Cardinal(Value and BitMask)
  else Output.QWords[LeftOffset div 8] := Value;
end;

function ElementBytes(const Name: string): Integer;
begin
  if IsIntegerFamily(Name) then
    if Name[Length(Name)] = 'd' then Exit(4) else Exit(8);
  if (Name = 'vaddps') or (Name = 'vminps') or (Name = 'vmaxps') or (Name = 'vpxord') or
    (Name = 'vmulps') or (Name = 'vsubps') or (Name = 'vdivps') or (Name = 'vpaddd') or (Name = 'vpsubd') then Exit(4);
  if (Name = 'vaddpd') or (Name = 'vminpd') or (Name = 'vmaxpd') or (Name = 'vpxorq') or
    (Name = 'vcvtps2pd') or (Name = 'vcvtdq2pd') or (Name = 'vmulpd') or (Name = 'vsubpd') or (Name = 'vdivpd') or (Name = 'vpaddq') or (Name = 'vpsubq') then Exit(8);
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
  if IsIntegerFamily(Name) then InitializeIntegerFamilyOperands(Data.Left, Data.Right, ElementBytes(Name), 0)
  else if IsIntegerArithmetic(Name) then InitializeIntegerOperands(Data.Left, Data.Right, ElementBytes(Name), 0)
  else if (Name = 'vcvtps2pd') or (Name = 'vcvtdq2pd') then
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
        if Name = 'vdivps' then
        begin
          Data.Right.Singles[I] := 1 shl (I mod 4);
          if (I and 2) <> 0 then Data.Right.Singles[I] := -Data.Right.Singles[I];
        end;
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
        if Name = 'vdivpd' then
        begin
          Data.Right.Doubles[I] := 1 shl (I mod 4);
          if (I and 2) <> 0 then Data.Right.Doubles[I] := -Data.Right.Doubles[I];
        end;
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
    if IsIntegerFamily(Name) then IntegerFamilyElementExpected(Name, Result, Data.Left, Data.Right, I * Size, J * Size, Size)
    else if IsIntegerArithmetic(Name) then IntegerElementExpected(Result, Data.Left, Data.Right, I * Size, J * Size, Size, (Name = 'vpsubd') or (Name = 'vpsubq'))
    else if Name = 'vaddps' then Result.Singles[I] := Data.Left.Singles[I] + Data.Right.Singles[J]
    else if Name = 'vaddpd' then Result.Doubles[I] := Data.Left.Doubles[I] + Data.Right.Doubles[J]
    else if Name = 'vmulps' then Result.Singles[I] := Data.Left.Singles[I] * Data.Right.Singles[J]
    else if Name = 'vmulpd' then Result.Doubles[I] := Data.Left.Doubles[I] * Data.Right.Doubles[J]
    else if Name = 'vsubps' then Result.Singles[I] := Data.Left.Singles[I] - Data.Right.Singles[J]
    else if Name = 'vsubpd' then Result.Doubles[I] := Data.Left.Doubles[I] - Data.Right.Doubles[J]
    else if Name = 'vdivps' then Result.Singles[I] := Data.Left.Singles[I] / Data.Right.Singles[J]
    else if Name = 'vdivpd' then Result.Doubles[I] := Data.Left.Doubles[I] / Data.Right.Doubles[J]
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

procedure FailRuntimePrerequisite(const Reason: string);
begin
  TDUnitX.CurrentRunner.Log(TLogLevel.Information, Reason);
  Assert.Fail(Reason);
end;

procedure TEvexRuntimeTests.RequireRuntime(RequiresVL: Boolean);
var
  Required: TEvexExtensions;
begin
  if System.SysUtils.GetEnvironmentVariable('NATIVEASM_EVEX_RUNTIME') <> '1' then
    FailRuntimePrerequisite('EVEX runtime not enabled: set NATIVEASM_EVEX_RUNTIME=1');
  Required := [eeAVX512F];
  if RequiresVL then Include(Required, eeAVX512VL);
  if not TEvexCpuFeatures.Supports(Required) then
    FailRuntimePrerequisite('EVEX runtime unavailable: CPU/OS state or required F/VL feature missing');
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
  if not TEvexCpuFeatures.SupportsForm(FormIndex) then FailRuntimePrerequisite('EVEX form not supported by current CPU/OS');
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
  for I := 0 to 542 do
  begin
    F := TEvexInstructionDb.Form(I);
    if (F^.TupleKind = etkFullMem) or (F^.RequiresVL <> RequiresVL) or not (F^.Layout in [eolRvm, eolRm]) or (F^.RmKind <> Kind) then Continue;
    VectorCase(I, $A55A, False, False, Guarded);
    VectorCase(I, $A55A, True, False, Guarded);
    Inc(Count);
  end;
  if RequiresVL then Assert.AreEqual(Integer(94), Integer(Count)) else Assert.AreEqual(Integer(47), Integer(Count));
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
  Hint: TEvexVectorLengthHint;
begin
  Count := 0;
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    Options := FormOptions(I);
    Operands := FormOperands(I, 0, xs4);
    Name := TEvexInstructionDb.MnemonicName(TEvexInstructionDb.Form(I)^.MnemonicIndex);
    case TEvexInstructionDb.Form(I)^.VectorLength of
      dbvl128: Hint := evlh128;
      dbvl256: Hint := evlh256;
      dbvl512: Hint := evlh512;
    else
      Hint := evlhAuto;
    end;
    Assert.AreEqual(Integer(I), Integer(TEvexInstructionEncoder.SelectForm(Name, Operands, Options, erNone, False, Hint)), Name);
    Assert.IsTrue(Length(TEvexInstructionEncoder.EncodeForm(I, Operands, Options)) > 0, Name);
    Inc(Count);
  end;
  Assert.AreEqual(Integer(2193), Integer(Count));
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
  for I := 0 to 542 do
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
  for I := 0 to 542 do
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

procedure TEvexRuntimeTests.ArithmeticRoundingCases(const Name: string);
var
  Data: TEvexRuntimeContext;
  Expected: TEvexRuntimeVector;
  Options: TEvexOptions;
  Mode: TEvexRoundingMode;
  F, Size, I, Rc, EffectiveRc: Integer;
  One, SignBit, Sign, A, B, Value: UInt64;
  Increment: Boolean;
begin
  RequireRuntime(False);
  Size := ElementBytes(Name);
  Options := Default(TEvexOptions);
  Options.MaskID := 1;
  Options.Zeroing := True;
  F := TEvexInstructionEncoder.SelectForm(Name, [VectorOperand(0, dbvl512), VectorOperand(1, dbvl512), VectorOperand(2, dbvl512)], Options);
  Assert.IsTrue(F >= 0);
  if Size = 4 then One := $3F800000 else One := UInt64($3FF0000000000000);
  SignBit := UInt64(1) shl (Size * 8 - 1);
  for Mode := erNone to erTruncate do
    for Rc := 0 to 3 do
    begin
      Data := Default(TEvexRuntimeContext);
      Data.Mask := $A55A;
      Data.RequestedMxcsr := $1F81 or (Cardinal(Rc) shl 13);
      Expected := Default(TEvexRuntimeVector);
      if Mode = erNone then EffectiveRc := Rc else EffectiveRc := Ord(Mode) - 1;
      for I := 0 to 64 div Size - 1 do
      begin
        if (I and 2) <> 0 then Sign := SignBit else Sign := 0;
        if (Name = 'vmulps') or (Name = 'vmulpd') then
        begin
          A := (One + 1) or Sign;
          B := One + 1;
          Value := (One + 2) or Sign;
        end
        else if (Name = 'vsubps') or (Name = 'vsubpd') then
        begin
          A := One or Sign;
          if Size = 4 then B := $33800000 else B := UInt64($3CA0000000000000);
          B := B or (Sign xor SignBit);
          Value := A;
        end
        else
        begin
          A := One or Sign;
          if Size = 4 then
          begin
            B := $40400000;
            Value := $3EAAAAAA;
          end
          else
          begin
            B := UInt64($4008000000000000);
            Value := UInt64($3FD5555555555555);
          end;
          Value := Value or Sign;
        end;
        Increment := ((EffectiveRc = 1) and (Sign <> 0)) or ((EffectiveRc = 2) and (Sign = 0));
        if (EffectiveRc = 0) and (Name = 'vdivps') then Increment := True;
        if Increment then Inc(Value);
        if Size = 4 then
        begin
          Data.Left.DWords[I] := Cardinal(A);
          Data.Right.DWords[I] := Cardinal(B);
          if (Data.Mask and (Cardinal(1) shl I)) <> 0 then Expected.DWords[I] := Cardinal(Value);
        end
        else
        begin
          Data.Left.QWords[I] := A;
          Data.Right.QWords[I] := B;
          if (Data.Mask and (Cardinal(1) shl I)) <> 0 then Expected.QWords[I] := Value;
        end;
      end;
      RunForm(F, Data, Options, Mode);
      CheckVector(Expected, Data.Output, Name + ' mode ' + IntToStr(Ord(Mode)) + ' MXCSR RC ' + IntToStr(Rc));
      Assert.AreEqual(Cardinal(Data.Mask), Cardinal(Data.MaskAfter), Name + ' mask preservation');
      if Mode = erNone then Assert.AreEqual(Cardinal(Data.RequestedMxcsr or $20), Cardinal(Data.ResultMxcsr), Name + ' precision positive control')
      else Assert.AreEqual(Cardinal(Data.RequestedMxcsr), Cardinal(Data.ResultMxcsr), Name + ' ER suppresses precision and preserves sticky flags');
    end;
end;

procedure TEvexRuntimeTests.ArithmeticExceptionCases(const Name: string; DivideByZero: Boolean);
var
  Data: TEvexRuntimeContext;
  Expected: TEvexRuntimeVector;
  Options: TEvexOptions;
  Mode: TEvexRoundingMode;
  F, Size, I, Scenario: Integer;
  One, Infinity, SignBit, Sign, A, B, Value: UInt64;
  ExpectedMxcsr, ExceptionFlag: Cardinal;
  Active, AnyActive: Boolean;
begin
  RequireRuntime(False);
  Size := ElementBytes(Name);
  Options := Default(TEvexOptions);
  F := TEvexInstructionEncoder.SelectForm(Name, [VectorOperand(0, dbvl512), VectorOperand(1, dbvl512), VectorOperand(2, dbvl512)], Options);
  Assert.IsTrue(F >= 0);
  if Size = 4 then
  begin
    One := $3F800000;
    Infinity := $7F800000;
  end
  else
  begin
    One := UInt64($3FF0000000000000);
    Infinity := UInt64($7FF0000000000000);
  end;
  SignBit := UInt64(1) shl (Size * 8 - 1);
  for Mode := erNone to erNearest do
    for Scenario := 0 to 4 do
    begin
      Data := Default(TEvexRuntimeContext);
      FillChar(Data.Destination, SizeOf(Data.Destination), $A5);
      FillChar(Data.Output, SizeOf(Data.Output), $CC);
      Expected := Default(TEvexRuntimeVector);
      Options := Default(TEvexOptions);
      if Scenario <> 0 then Options.MaskID := 1;
      Options.Zeroing := (Scenario = 2) or (Scenario = 4);
      if (Scenario = 1) or (Scenario = 2) then Data.Mask := 0 else Data.Mask := $A55A;
      if DivideByZero then
      begin
        Data.RequestedMxcsr := $1F81;
        ExceptionFlag := 4;
      end
      else
      begin
        Data.RequestedMxcsr := $1F84;
        ExceptionFlag := 1;
      end;
      AnyActive := False;
      for I := 0 to 64 div Size - 1 do
      begin
        if (I and 2) <> 0 then Sign := SignBit else Sign := 0;
        if DivideByZero then
        begin
          A := One or Sign;
          B := 0;
          Value := Infinity or Sign;
        end
        else
        begin
          if (Name = 'vmulps') or (Name = 'vmulpd') or (Name = 'vsubps') or (Name = 'vsubpd') then A := Infinity or Sign else A := 0;
          if (Name = 'vsubps') or (Name = 'vsubpd') then B := A else B := 0;
          if Size = 4 then Value := $FFC00000 else Value := UInt64($FFF8000000000000);
        end;
        Active := (Options.MaskID = 0) or ((Data.Mask and (Cardinal(1) shl I)) <> 0);
        AnyActive := AnyActive or Active;
        if Size = 4 then
        begin
          Data.Left.DWords[I] := Cardinal(A);
          Data.Right.DWords[I] := Cardinal(B);
          if Active then Expected.DWords[I] := Cardinal(Value)
          else if not Options.Zeroing then Expected.DWords[I] := Data.Destination.DWords[I];
        end
        else
        begin
          Data.Left.QWords[I] := A;
          Data.Right.QWords[I] := B;
          if Active then Expected.QWords[I] := Value
          else if not Options.Zeroing then Expected.QWords[I] := Data.Destination.QWords[I];
        end;
      end;
      ExpectedMxcsr := Data.RequestedMxcsr;
      if (Mode = erNone) and AnyActive then ExpectedMxcsr := ExpectedMxcsr or ExceptionFlag;
      RunForm(F, Data, Options, Mode);
      CheckVector(Expected, Data.Output, Name + ' exception mode ' + IntToStr(Ord(Mode)) + ' scenario ' + IntToStr(Scenario));
      Assert.AreEqual(Cardinal(Data.Mask), Cardinal(Data.MaskAfter), Name + ' exception mask preservation');
      Assert.AreEqual(ExpectedMxcsr, Cardinal(Data.ResultMxcsr), Name + ' masked/SAE exception flags');
    end;
end;

procedure TEvexRuntimeTests.MultiplyEmbeddedRounding;
begin
  ArithmeticRoundingCases('vmulps');
  ArithmeticRoundingCases('vmulpd');
end;

procedure TEvexRuntimeTests.SubtractEmbeddedRounding;
begin
  ArithmeticRoundingCases('vsubps');
  ArithmeticRoundingCases('vsubpd');
end;

procedure TEvexRuntimeTests.DivideEmbeddedRounding;
begin
  ArithmeticRoundingCases('vdivps');
  ArithmeticRoundingCases('vdivpd');
end;

procedure TEvexRuntimeTests.ArithmeticInvalidExceptions;
const
  Names: array[0..5] of string = ('vmulps', 'vmulpd', 'vsubps', 'vsubpd', 'vdivps', 'vdivpd');
var
  I: Integer;
begin
  for I := 0 to High(Names) do ArithmeticExceptionCases(Names[I], False);
end;

procedure TEvexRuntimeTests.DivisionByZeroExceptions;
begin
  ArithmeticExceptionCases('vdivps', True);
  ArithmeticExceptionCases('vdivpd', True);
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
  for I := 0 to 542 do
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

procedure TEvexRuntimeTests.IntegerScalarOracleContract;
const
  Names: array[0..3] of string = ('vpaddd', 'vpaddq', 'vpsubd', 'vpsubq');
  ExpectedD: array[0..3, 0..7] of Cardinal = (
    ($00000000, $80000000, $80000001, $00000001, $11111110, $00000000, $FFFFFFFE, $00020001),
    ($FFFFFFFE, $7FFFFFFE, $7FFFFFFF, $FFFFFFFF, $13579BE0, $FFFFFE00, $00000000, $FFFFFFFF),
    ($00000000, $80000000, $80000001, $00000001, $12345679, $FFFFFF01, $00000000, $00010001),
    ($FFFFFFFE, $7FFFFFFE, $7FFFFFFF, $FFFFFFFF, $12345677, $FFFFFEFF, $FFFFFFFE, $0000FFFF)
  );
  ExpectedQ: array[0..3, 0..7] of UInt64 = (
    (UInt64($0000000000000000), UInt64($8000000000000000), UInt64($8000000000000001), UInt64($0000000000000001), UInt64($FFFFFFFFFFFFFFFF), UInt64($0000000000000000), UInt64($FFFFFFFFFFFFFFFE), UInt64($0000000200000001)),
    (UInt64($FFFFFFFFFFFFFFFE), UInt64($7FFFFFFFFFFFFFFE), UInt64($7FFFFFFFFFFFFFFF), UInt64($FFFFFFFFFFFFFFFF), UInt64($02468ACF13579BDF), UInt64($FFFFFFFE00000000), UInt64($0000000000000000), UInt64($FFFFFFFFFFFFFFFF)),
    (UInt64($0000000000000000), UInt64($8000000000000000), UInt64($8000000000000001), UInt64($0000000000000001), UInt64($0123456789ABCDF0), UInt64($FFFFFFFF00000001), UInt64($0000000000000000), UInt64($0000000100000001)),
    (UInt64($FFFFFFFFFFFFFFFE), UInt64($7FFFFFFFFFFFFFFE), UInt64($7FFFFFFFFFFFFFFF), UInt64($FFFFFFFFFFFFFFFF), UInt64($0123456789ABCDEE), UInt64($FFFFFFFEFFFFFFFF), UInt64($FFFFFFFFFFFFFFFE), UInt64($00000000FFFFFFFF))
  );
var
  Data: TEvexRuntimeContext;
  Options: TEvexOptions;
  Actual, Expected: TEvexRuntimeVector;
  N, W, Broadcast, Mode, I, Size, Row: Integer;
begin
  for N := 0 to 3 do
    for W := 0 to 2 do
      for Broadcast := 0 to 1 do
        for Mode := 0 to 4 do
        begin
          InitializeVectorCase(Names[N], Data);
          Size := ElementBytes(Names[N]);
          Data.Mask := $A55A;
          if Mode in [1, 2] then Data.Mask := 0;
          Options := Default(TEvexOptions);
          if Mode <> 0 then Options.MaskID := 1;
          Options.Zeroing := Mode in [2, 4];
          Options.Broadcast := Broadcast = 1;
          Actual := ScalarVectorExpected(Names[N], Data, 16 shl W, Options);
          Expected := Default(TEvexRuntimeVector);
          Row := Broadcast * 2 + N div 2;
          for I := 0 to (16 shl W) div Size - 1 do
            if (Mode = 0) or ((Data.Mask and (Cardinal(1) shl I)) <> 0) then
            begin
              if Size = 4 then Expected.DWords[I] := ExpectedD[Row, I mod 8]
              else Expected.QWords[I] := ExpectedQ[Row, I mod 8];
            end
            else if not Options.Zeroing then Move(Data.Destination.Bytes[I * Size], Expected.Bytes[I * Size], Size);
          CheckVector(Expected, Actual, Names[N] + ' checked modular oracle');
        end;
end;

procedure TEvexRuntimeTests.IntegerCase(FormIndex: Integer; Mask: Cardinal; Zeroing, Unmasked: Boolean;
  Rotation, RoundingControl, MemoryMode: Integer);
var
  F: PEvexDbForm;
  Data, Before: TEvexRuntimeContext;
  Expected: TEvexRuntimeVector;
  Options: TEvexOptions;
  Name: string;
  Window, ExpectedMemory: TBytes;
  Guard: TGuardedRuntimeMemory;
  Size, ReadBytes: Integer;
begin
  F := TEvexInstructionDb.Form(FormIndex);
  RequireRuntime(F^.RequiresVL);
  Name := TEvexInstructionDb.MnemonicName(F^.MnemonicIndex);
  Assert.IsTrue(IsIntegerArithmetic(Name) or IsIntegerFamily(Name));
  Size := ElementBytes(Name);
  InitializeVectorCase(Name, Data);
  if IsIntegerFamily(Name) then InitializeIntegerFamilyOperands(Data.Left, Data.Right, Size, Rotation)
  else InitializeIntegerOperands(Data.Left, Data.Right, Size, Rotation);
  Data.Mask := Mask;
  Data.RequestedMxcsr := $1F85 or (Cardinal(RoundingControl) shl 13);
  Options := FormOptions(FormIndex, Zeroing, Unmasked);
  Expected := ScalarVectorExpected(Name, Data, VectorBytes(F^.RegisterLength), Options);
  Guard := nil;
  try
    if F^.RmKind in [ermMemory, ermBroadcast] then
    begin
      ReadBytes := TX86MemoryOperand.Create(TX86Address.BaseDisp(TX86RegisterRef.Gp(2, xrw64)), F^.RmSize).SizeBytes;
      if MemoryMode = 0 then
      begin
        SetLength(Window, ReadBytes + 32);
        FillChar(Window[0], Length(Window), $D3);
        Move(Data.Right, Window[16], ReadBytes);
        ExpectedMemory := Copy(Window);
        Data.Memory := @Window[16];
      end
      else if MemoryMode = 1 then
      begin
        Assert.AreEqual(Cardinal(1), Mask);
        Assert.IsFalse(Unmasked);
        Guard := TGuardedRuntimeMemory.Create;
        SetLength(ExpectedMemory, Integer(Guard.PageSize));
        FillChar(ExpectedMemory[0], Length(ExpectedMemory), $D3);
        Move(Data.Right, ExpectedMemory[Length(ExpectedMemory) - Size], Size);
        Move(ExpectedMemory[0], Guard.Base^, Length(ExpectedMemory));
        Data.Memory := Guard.At(Integer(Guard.PageSize) - Size);
      end
      else
      begin
        Assert.AreEqual(Integer(2), MemoryMode);
        Assert.AreEqual(Cardinal(0), Mask);
        Assert.IsFalse(Unmasked);
        Data.Memory := nil;
      end;
    end;
    Before := Data;
    RunForm(FormIndex, Data, Options);
    CheckVector(Expected, Data.Output, Name + ' modular integer result');
    Assert.AreEqual(Cardinal(Mask and $FFFF), Cardinal(Data.MaskAfter), Name + ' read-only mask');
    Assert.AreEqual(Cardinal(Before.RequestedMxcsr), Cardinal(Data.ResultMxcsr), Name + ' unchanged MXCSR');
    Assert.IsTrue(CompareMem(@Before.Left, @Data.Left, 256), Name + ' input context unchanged');
    if Guard <> nil then Assert.IsTrue(CompareMem(Guard.Base, @ExpectedMemory[0], Length(ExpectedMemory)), Name + ' guard-page input unchanged')
    else if Length(Window) <> 0 then Assert.IsTrue(CompareMem(@Window[0], @ExpectedMemory[0], Length(Window)), Name + ' memory input unchanged');
  finally
    Guard.Free;
  end;
end;

procedure TEvexRuntimeTests.IntegerWraparoundAllForms;
var
  I, Rotation: Integer;
begin
  RequireRuntime(True);
  for I := 264 to 299 do
    for Rotation := 0 to 7 do IntegerCase(I, $FFFF, False, True, Rotation, 0, 0);
end;

procedure TEvexRuntimeTests.IntegerMxcsrPreservation;
var
  I, RC, Mode: Integer;
  Mask: Cardinal;
begin
  RequireRuntime(True);
  for I := 264 to 299 do
    if TEvexInstructionDb.Form(I)^.RmKind = ermRegister then
      for RC := 0 to 3 do
        for Mode := 0 to 4 do
        begin
          Mask := $A55A;
          if Mode in [1, 2] then Mask := 0;
          IntegerCase(I, Mask, Mode in [2, 4], Mode = 0, 0, RC, 0);
        end;
end;

procedure TEvexRuntimeTests.IntegerMaskedGuardPage;
var
  I, Mode: Integer;
begin
  RequireRuntime(True);
  for I := 264 to 299 do
    if TEvexInstructionDb.Form(I)^.RmKind in [ermMemory, ermBroadcast] then
      for Mode := 0 to 1 do IntegerCase(I, 1, Mode = 1, False, 0, 0, 1);
end;

procedure TEvexRuntimeTests.IntegerZeroMaskNullBase;
var
  I, Mode: Integer;
begin
  RequireRuntime(True);
  for I := 264 to 299 do
    if TEvexInstructionDb.Form(I)^.RmKind in [ermMemory, ermBroadcast] then
      for Mode := 0 to 1 do IntegerCase(I, 0, Mode = 1, False, 0, 0, 2);
end;

procedure TEvexRuntimeTests.IntegerFamilyAllForms;
var
  I, Rotation: Integer;
begin
  RequireRuntime(True);
  for I := 300 to 542 do
    for Rotation := 0 to 15 do IntegerCase(I, $FFFF, False, True, Rotation, 0, 0);
end;

procedure TEvexRuntimeTests.IntegerFamilyMxcsrPreservation;
var
  I, RC, Mode: Integer;
  Mask: Cardinal;
begin
  RequireRuntime(True);
  for I := 300 to 542 do
    if TEvexInstructionDb.Form(I)^.RmKind = ermRegister then
      for RC := 0 to 3 do
        for Mode := 0 to 4 do
        begin
          Mask := $A55A;
          if Mode in [1, 2] then Mask := 0;
          IntegerCase(I, Mask, Mode in [2, 4], Mode = 0, 0, RC, 0);
        end;
end;

procedure TEvexRuntimeTests.IntegerFamilyMaskedGuardPage;
var
  I, Mode: Integer;
begin
  RequireRuntime(True);
  for I := 300 to 542 do
    if TEvexInstructionDb.Form(I)^.RmKind in [ermMemory, ermBroadcast] then
      for Mode := 0 to 1 do IntegerCase(I, 1, Mode = 1, False, 0, 0, 1);
end;

procedure TEvexRuntimeTests.IntegerFamilyZeroMaskNullBase;
var
  I, Mode: Integer;
begin
  RequireRuntime(True);
  for I := 300 to 542 do
    if TEvexInstructionDb.Form(I)^.RmKind in [ermMemory, ermBroadcast] then
      for Mode := 0 to 1 do IntegerCase(I, 0, Mode = 1, False, 0, 0, 2);
end;

procedure TEvexRuntimeTests.FmaCase(FormIndex, Pattern: Integer; Mask: Cardinal; Zeroing, Unmasked: Boolean;
  RoundingControl, MemoryMode: Integer; Rounding: TEvexRoundingMode; Disp: Integer);
var
  F: PEvexDbForm;
  Data, Before: TEvexRuntimeContext;
  Expected: TEvexRuntimeVector;
  Options: TEvexOptions;
  Window, ExpectedMemory: TBytes;
  Guard: TGuardedRuntimeMemory;
  Name: string;
  N, I, Size, RC, Row, ReadBytes: Integer;
  ExpectedMxcsr: Cardinal;
begin
  F := TEvexInstructionDb.Form(FormIndex);
  RequireRuntime(F^.RequiresVL);
  N := (FormIndex - 543) div 9;
  Assert.IsTrue((N >= 0) and (N <= 35));
  Assert.IsTrue((Pattern >= 0) and (Pattern < CFmaPatternCount));
  Name := TEvexInstructionDb.MnemonicName(F^.MnemonicIndex);
  Size := 4;
  if Odd(N) then Size := 8;
  Data := Default(TEvexRuntimeContext);
  for I := 0 to 64 div Size - 1 do
  begin
    if Size = 4 then
    begin
      Data.Destination.DWords[I] := Cardinal(CFmaInputs[N, Pattern].Destination[I]);
      Data.Left.DWords[I] := Cardinal(CFmaInputs[N, Pattern].Left[I]);
      Data.Right.DWords[I] := Cardinal(CFmaInputs[N, Pattern].Right[I]);
    end
    else
    begin
      Data.Destination.QWords[I] := CFmaInputs[N, Pattern].Destination[I];
      Data.Left.QWords[I] := CFmaInputs[N, Pattern].Left[I];
      Data.Right.QWords[I] := CFmaInputs[N, Pattern].Right[I];
    end;
  end;
  Data.Mask := Mask;
  Data.RequestedMxcsr := $1F84 or (Cardinal(RoundingControl) shl 13);
  ExpectedMxcsr := Data.RequestedMxcsr;
  Options := FormOptions(FormIndex, Zeroing, Unmasked);
  RC := RoundingControl;
  if Rounding <> erNone then RC := Ord(Rounding) - 1;
  Row := ((N * CFmaPatternCount + Pattern) * 2 + Ord(Options.Broadcast)) * 4 + RC;
  Expected := Default(TEvexRuntimeVector);
  for I := 0 to VectorBytes(F^.RegisterLength) div Size - 1 do
    if Unmasked or ((Mask and (Cardinal(1) shl I)) <> 0) then
    begin
      if Size = 4 then Expected.DWords[I] := Cardinal(CFmaResults[Row].Values[I])
      else Expected.QWords[I] := CFmaResults[Row].Values[I];
      if Rounding = erNone then ExpectedMxcsr := ExpectedMxcsr or CFmaResults[Row].Raised[I];
    end
    else if not Zeroing then Move(Data.Destination.Bytes[I * Size], Expected.Bytes[I * Size], Size);
  Guard := nil;
  try
    if F^.RmKind in [ermMemory, ermBroadcast] then
    begin
      ReadBytes := TX86MemoryOperand.Create(TX86Address.BaseDisp(TX86RegisterRef.Gp(2, xrw64)), F^.RmSize).SizeBytes;
      if MemoryMode = 0 then
      begin
        SetLength(Window, 32768);
        FillChar(Window[0], Length(Window), $D3);
        Move(Data.Right, Window[16384 + Disp], ReadBytes);
        ExpectedMemory := Copy(Window);
        Data.Memory := @Window[16384];
      end
      else if MemoryMode = 1 then
      begin
        Assert.AreEqual(Cardinal(1), Mask);
        Assert.IsFalse(Unmasked);
        Assert.AreEqual(Integer(0), Disp);
        Guard := TGuardedRuntimeMemory.Create;
        SetLength(ExpectedMemory, Integer(Guard.PageSize));
        FillChar(ExpectedMemory[0], Length(ExpectedMemory), $D3);
        Move(Data.Right, ExpectedMemory[Length(ExpectedMemory) - Size], Size);
        Move(ExpectedMemory[0], Guard.Base^, Length(ExpectedMemory));
        Data.Memory := Guard.At(Integer(Guard.PageSize) - Size);
      end
      else
      begin
        Assert.AreEqual(Integer(2), MemoryMode);
        Assert.AreEqual(Cardinal(0), Mask);
        Assert.AreEqual(Integer(0), Disp);
        Assert.IsFalse(Unmasked);
        Data.Memory := nil;
      end;
    end;
    Before := Data;
    RunForm(FormIndex, Data, Options, Rounding, False, Disp);
    CheckVector(Expected, Data.Output, Name + ' single-rounded FMA result');
    Assert.AreEqual(Cardinal(Mask and $FFFF), Cardinal(Data.MaskAfter), Name + ' read-only mask');
    Assert.AreEqual(Cardinal(ExpectedMxcsr), Cardinal(Data.ResultMxcsr), Name + ' active-lane exception flags');
    Assert.IsTrue(CompareMem(@Before.Left, @Data.Left, 256), Name + ' input context unchanged');
    if Guard <> nil then Assert.IsTrue(CompareMem(Guard.Base, @ExpectedMemory[0], Length(ExpectedMemory)), Name + ' guard input unchanged')
    else if Length(Window) <> 0 then Assert.IsTrue(CompareMem(@Window[0], @ExpectedMemory[0], Length(Window)), Name + ' memory input unchanged');
  finally
    Guard.Free;
  end;
end;

procedure TEvexRuntimeTests.FmaOracleContract;
var
  N, RC, Row: Integer;
  Expected: UInt64;
begin
  Assert.AreEqual(Integer(10), Integer(CFmaPatternCount));
  Assert.AreEqual(Integer(36), Integer(Length(CFmaInputs)));
  Assert.AreEqual(Integer(2880), Integer(Length(CFmaResults)));
  for N := 0 to 5 do
    for RC := 0 to 3 do
    begin
      Row := ((N * CFmaPatternCount + 1) * 2) * 4 + RC;
      if Odd(N) then Expected := UInt64($B970000000000000) else Expected := UInt64($A8800000);
      Assert.IsTrue(CFmaResults[Row].Values[0] = Expected, '132/213/231 fused cancellation, not mul/add');
      Assert.AreEqual(Byte(0), Byte(CFmaResults[Row].Raised[0]));
    end;
end;

procedure TEvexRuntimeTests.FmaAllForms;
var
  I, Pattern, RC: Integer;
begin
  RequireRuntime(True);
  for I := 543 to 866 do
    for Pattern := 0 to CFmaPatternCount - 1 do
      for RC := 0 to 3 do FmaCase(I, Pattern, 0, False, True, RC, 0);
end;

procedure TEvexRuntimeTests.FmaMaskAndMxcsr;
var
  I, RC, Pattern, Mode: Integer;
  Mask: Cardinal;
begin
  RequireRuntime(True);
  for I := 543 to 866 do
    for RC := 0 to 3 do
      for Pattern := 0 to 1 do
        for Mode := 0 to 3 do
        begin
          Mask := 0;
          if Mode >= 2 then Mask := $A55A;
          FmaCase(I, Pattern * 6, Mask, Odd(Mode), False, RC, 0);
        end;
end;

procedure TEvexRuntimeTests.FmaEmbeddedRounding;
var
  N, Pattern, RC: Integer;
  Rounding: TEvexRoundingMode;
begin
  RequireRuntime(False);
  for N := 0 to 35 do
    for Pattern := 0 to CFmaPatternCount - 1 do
      for RC := 0 to 3 do
        for Rounding := erNearest to erTruncate do
          FmaCase(543 + N * 9 + 6, Pattern, 0, False, True, RC, 0, Rounding);
end;

procedure TEvexRuntimeTests.FmaMaskedGuardPage;
var
  I, Mode: Integer;
begin
  RequireRuntime(True);
  for I := 543 to 866 do
    if TEvexInstructionDb.Form(I)^.RmKind in [ermMemory, ermBroadcast] then
      for Mode := 0 to 1 do FmaCase(I, 0, 1, Mode = 1, False, 0, 1);
end;

procedure TEvexRuntimeTests.FmaZeroMaskNullBase;
var
  I, Mode: Integer;
begin
  RequireRuntime(True);
  for I := 543 to 866 do
    if TEvexInstructionDb.Form(I)^.RmKind in [ermMemory, ermBroadcast] then
      for Mode := 0 to 1 do FmaCase(I, 6, 0, Mode = 1, False, 0, 2);
end;

procedure TEvexRuntimeTests.FmaCompressedDisplacements;
var
  I, J, Scale, Disp: Integer;
begin
  RequireRuntime(True);
  for I := 543 to 866 do
    if TEvexInstructionDb.Form(I)^.RmKind in [ermMemory, ermBroadcast] then
    begin
      Scale := TEvexInstructionDb.Form(I)^.TupleScale;
      for J := 0 to 5 do
      begin
        case J of
          0: Disp := -128 * Scale;
          1: Disp := 127 * Scale;
          2: Disp := -129 * Scale;
          3: Disp := 128 * Scale;
          4: Disp := Scale + 1;
        else Disp := -Scale - 1;
        end;
        FmaCase(I, 0, $A55A, False, False, 0, 0, erNone, Disp);
      end;
    end;
end;

procedure InitializePermutationInputs(N, Pattern: Integer; out D, L, R: TEvexRuntimeVector);
const
  SpecialD: array[0..7] of Cardinal = (0, 1, $80000000, $7F800001, $7FC12345, $FFFFFFFF, $7F800000, $FF800000);
  SpecialQ: array[0..7] of UInt64 = (0, 1, UInt64($8000000000000000), UInt64($7FF0000000000001),
    UInt64($7FF8123456789ABC), UInt64($FFFFFFFFFFFFFFFF), UInt64($7FF0000000000000), UInt64($FFF0000000000000));
  IndexPattern: array[0..7] of Byte = (0, 1, 2, 3, 7, 8, 15, 16);
var
  Which, I, Size: Integer;
  Value, IndexValue, Mask: UInt64;
  Vectors: array[0..2] of TEvexRuntimeVector;
begin
  Size := 4;
  if Odd(N) then Size := 8;
  Mask := UInt64($FFFFFFFF);
  if Size = 8 then Mask := UInt64($FFFFFFFFFFFFFFFF);
  for Which := 0 to 2 do
    for I := 0 to 64 div Size - 1 do
    begin
      Value := UInt64($10203040) * UInt64(Which + 1) + UInt64(I) * UInt64($01010101) + UInt64(Pattern) * UInt64($10001);
      if Pattern = 7 then
        if Size = 4 then Value := SpecialD[(I + Which * 3) mod 8] else Value := SpecialQ[(I + Which * 3) mod 8];
      case Pattern of
        0: IndexValue := UInt64(I);
        1: IndexValue := UInt64(31 - I);
        2: IndexValue := UInt64(I + 16);
        3: IndexValue := UInt64(2 * I + 1);
        4: IndexValue := UInt64(I) or (Mask and not UInt64(31));
        5: IndexValue := UInt64(IndexPattern[I mod 8]);
        6: IndexValue := (UInt64(1) shl (Size * 8 - 1)) or UInt64(31 - I);
      else IndexValue := UInt64(3 * I + 5);
      end;
      if ((N < 4) and (Which = 0)) or ((N >= 4) and (N < 12) and (Which = 1)) or
        ((N >= 12) and (N < 14) and (Which = 2)) then Value := IndexValue;
      if Size = 4 then Vectors[Which].DWords[I] := Cardinal(Value and Mask) else Vectors[Which].QWords[I] := Value;
    end;
  D := Vectors[0];
  L := Vectors[1];
  R := Vectors[2];
end;

function PermutationExpected(N, Width: Integer; Broadcast: Boolean; const D, L, R: TEvexRuntimeVector): TEvexRuntimeVector;
var
  I, Size, Count, LaneCount, Index, Offset, TableSlot: Integer;
  Selector: UInt64;
  Source: TEvexRuntimeVector;
  function Lane(const V: TEvexRuntimeVector; Slot: Integer): UInt64;
  begin
    if Size = 4 then Result := UInt64(V.DWords[Slot]) else Result := V.QWords[Slot];
  end;
begin
  Result := Default(TEvexRuntimeVector);
  Size := 4;
  if Odd(N) then Size := 8;
  Count := Width div Size;
  LaneCount := 16 div Size;
  for I := 0 to Count - 1 do
  begin
    if N < 8 then
    begin
      if N < 4 then begin Selector := Lane(D, I); Source := L; end
      else begin Selector := Lane(L, I); Source := D; end;
      Index := Integer(Selector and UInt64(2 * Count - 1));
      if Index >= Count then
      begin
        Source := R;
        Dec(Index, Count);
        if Broadcast then Index := 0;
      end;
    end
    else if N < 12 then
    begin
      Index := Integer(Lane(L, I) and UInt64(Count - 1));
      Source := R;
      if Broadcast then Index := 0;
    end
    else if N < 14 then
    begin
      TableSlot := I;
      if Broadcast then TableSlot := 0;
      Selector := Lane(R, TableSlot);
      if Size = 8 then Selector := Selector shr 1;
      Index := (I div LaneCount) * LaneCount + Integer(Selector and UInt64(LaneCount - 1));
      Source := L;
    end
    else
    begin
      Offset := 0;
      if N in [16, 17, 20, 21] then Offset := LaneCount div 2;
      Index := (I div LaneCount) * LaneCount + (I mod LaneCount) div 2 + Offset;
      Source := L;
      if Odd(I) then
      begin
        Source := R;
        if Broadcast then Index := 0;
      end;
    end;
    Move(Source.Bytes[Index * Size], Result.Bytes[I * Size], Size);
  end;
end;

procedure TEvexRuntimeTests.PermutationCase(FormIndex, Pattern: Integer; Mask: Cardinal; Zeroing, Unmasked: Boolean;
  RoundingControl, MemoryMode: Integer; Disp: Integer);
var
  F: PEvexDbForm;
  Data, Before: TEvexRuntimeContext;
  Expected: TEvexRuntimeVector;
  Options: TEvexOptions;
  Window, ExpectedMemory: TBytes;
  Guard: TGuardedRuntimeMemory;
  N, I, Size, ReadBytes: Integer;
  Raised: Boolean;
  Name: string;
begin
  F := TEvexInstructionDb.Form(FormIndex);
  RequireRuntime(F^.RequiresVL);
  N := Integer(F^.MnemonicIndex) - 107;
  Assert.IsTrue((N >= 0) and (N < 22));
  Assert.IsTrue((Pattern >= 0) and (Pattern < 8));
  Name := TEvexInstructionDb.MnemonicName(F^.MnemonicIndex);
  Size := 4;
  if Odd(N) then Size := 8;
  Data := Default(TEvexRuntimeContext);
  InitializePermutationInputs(N, Pattern, Data.Destination, Data.Left, Data.Right);
  Data.Mask := Mask;
  Data.RequestedMxcsr := $1F85 or (Cardinal(RoundingControl) shl 13);
  Options := FormOptions(FormIndex, Zeroing, Unmasked);
  Expected := PermutationExpected(N, VectorBytes(F^.RegisterLength), Options.Broadcast, Data.Destination, Data.Left, Data.Right);
  for I := 0 to VectorBytes(F^.RegisterLength) div Size - 1 do
    if not Unmasked and ((Mask and (Cardinal(1) shl I)) = 0) then
      if Zeroing then FillChar(Expected.Bytes[I * Size], Size, 0)
      else Move(Data.Destination.Bytes[I * Size], Expected.Bytes[I * Size], Size);
  Guard := nil;
  try
    if F^.RmKind <> ermRegister then
    begin
      ReadBytes := TX86MemoryOperand.Create(TX86Address.BaseDisp(TX86RegisterRef.Gp(2, xrw64)), F^.RmSize).SizeBytes;
      if MemoryMode = 0 then
      begin
        SetLength(Window, 32768);
        FillChar(Window[0], Length(Window), $D3);
        Move(Data.Right, Window[16384 + Disp], ReadBytes);
        ExpectedMemory := Copy(Window);
        Data.Memory := @Window[16384];
      end
      else
      begin
        Assert.AreEqual(Integer(0), Disp);
        Guard := TGuardedRuntimeMemory.Create;
        SetLength(ExpectedMemory, Integer(Guard.PageSize));
        FillChar(ExpectedMemory[0], Length(ExpectedMemory), $D3);
        if MemoryMode = 1 then
        begin
          Move(Data.Right, ExpectedMemory[Length(ExpectedMemory) - ReadBytes], ReadBytes);
          Data.Memory := Guard.At(Integer(Guard.PageSize) - ReadBytes);
        end
        else
        begin
          Assert.AreEqual(Integer(2), MemoryMode);
          Assert.AreEqual(Cardinal(0), Mask);
          Assert.IsFalse(Unmasked);
          Data.Memory := Pointer(NativeUInt(Guard.Base) + NativeUInt(Guard.PageSize));
        end;
        Move(ExpectedMemory[0], Guard.Base^, Length(ExpectedMemory));
      end;
    end;
    Before := Data;
    if MemoryMode = 2 then
    begin
      Raised := False;
      try RunForm(FormIndex, Data, Options);
      except on EAccessViolation do Raised := True; end;
      Assert.IsTrue(Raised, Name + ' E4NF must not suppress the invalid memory access');
    end
    else
    begin
      RunForm(FormIndex, Data, Options, erNone, False, Disp);
      CheckVector(Expected, Data.Output, Name + ' permutation result');
      Assert.AreEqual(Cardinal(Mask and $FFFF), Cardinal(Data.MaskAfter), Name + ' read-only mask');
      Assert.AreEqual(Cardinal(Data.RequestedMxcsr), Cardinal(Data.ResultMxcsr), Name + ' raw bits preserve MXCSR');
      Assert.IsTrue(CompareMem(@Before.Left, @Data.Left, 256), Name + ' input context unchanged');
    end;
    if Guard <> nil then Assert.IsTrue(CompareMem(Guard.Base, @ExpectedMemory[0], Length(ExpectedMemory)), Name + ' guard input unchanged')
    else if Length(Window) <> 0 then Assert.IsTrue(CompareMem(@Window[0], @ExpectedMemory[0], Length(Window)), Name + ' memory input unchanged');
  finally
    Guard.Free;
  end;
end;

procedure TEvexRuntimeTests.PermutationAllForms;
var I, Pattern: Integer;
begin
  RequireRuntime(True);
  for I := 867 to 1052 do
    for Pattern := 0 to 7 do PermutationCase(I, Pattern, 0, False, True, 0, 0);
end;

procedure TEvexRuntimeTests.PermutationMaskAndMxcsr;
var I, RC, Mode: Integer; Mask: Cardinal;
begin
  RequireRuntime(True);
  for I := 867 to 1052 do
    for RC := 0 to 3 do
      for Mode := 0 to 3 do
      begin
        Mask := 0;
        if Mode >= 2 then Mask := $A55A;
        PermutationCase(I, 7, Mask, Odd(Mode), False, RC, 0);
      end;
end;

procedure TEvexRuntimeTests.PermutationGuardedMemory;
var I, Mode: Integer;
begin
  RequireRuntime(True);
  for I := 867 to 1052 do
    if TEvexInstructionDb.Form(I)^.RmKind <> ermRegister then
      for Mode := 0 to 1 do PermutationCase(I, 1, 1, Odd(Mode), False, 0, 1);
end;

procedure TEvexRuntimeTests.PermutationMemoryFaultContract;
var I, Mode: Integer;
begin
  RequireRuntime(True);
  for I := 867 to 1052 do
    if TEvexInstructionDb.Form(I)^.RmKind <> ermRegister then
      for Mode := 0 to 1 do PermutationCase(I, 1, 0, Odd(Mode), False, 0, 2);
end;

procedure TEvexRuntimeTests.PermutationCompressedDisplacements;
var I, J, Scale, Disp: Integer;
begin
  RequireRuntime(True);
  for I := 867 to 1052 do
    if TEvexInstructionDb.Form(I)^.RmKind <> ermRegister then
    begin
      Scale := TEvexInstructionDb.Form(I)^.TupleScale;
      for J := 0 to 5 do
      begin
        case J of
          0: Disp := -128 * Scale;
          1: Disp := 127 * Scale;
          2: Disp := -129 * Scale;
          3: Disp := 128 * Scale;
          4: Disp := Scale + 1;
        else Disp := -Scale - 1;
        end;
        PermutationCase(I, 4, $A55A, False, False, 0, 0, Disp);
      end;
    end;
end;

{$I NativeAsm.Tests.EvexPermutation.Oracle.inc}

{$I NativeAsm.Tests.EvexInteger.Oracle.inc}

initialization
  TDUnitX.RegisterTestFixture(TEvexRuntimeTests);

end.
