unit NativeAsm.InstructionDB;

{
  NativeAsm x64 JIT Builder - Static Instruction Descriptor Database
  ====================================================================

  Runtime design
  --------------
  * No JSON parser is used by the JIT/runtime.
  * Tools/generate_instruction_db.py reads AsmJit's isa_x86.json at development
    time and emits NativeAsm.InstructionDB.Generated.pas.
  * The generated table preserves the selected legacy x64 subset and appends
    deliberately selected REX2/EVEX/APX forms without changing legacy ordinals.
  * Unsupported encoding forms remain excluded by the generator.
  * Unknown selected encoding tokens are fatal to generation (fail closed).

  The descriptor layer preserves source facts separately from NativeAsm
  support/canonicalization. NativeSupport is per form, never per mnemonic.
}

{$ALIGN ON}
{$MINENUMSIZE 4}

interface

uses
  System.SysUtils,
  NativeAsm.Types;

type
  TSourceArch = (
    saAny,
    saX64
  );

  TEncodingForm = (
    efNone,
    efMR,
    efRM,
    efM,
    efR,
    efOP,
    efOther,
    efRVM,
    efVMR,
    efVRM
  );

  TOpcodeMap = (
    omPrimary,
    om0F,
    om0F38,
    om0F3A
  );

  TMandatoryPrefix = (
    mpNone,
    mpNP,
    mp66,
    mpF2,
    mpF3
  );

  TDbEncodingFamily = (
    dbefLegacy,
    dbefVex,
    dbefEvex
  );

  TDbExplicitPrefix = (
    dbepAuto,
    dbepRex2,
    dbepVex,
    dbepEvex
  );

  TDbEffectivePrefix = (
    dbpLegacyRex,
    dbpRex2,
    dbpVex,
    dbpEvex
  );

  TDbOpcodeMapEx = (
    dbom0,
    dbom1,
    dbom2,
    dbom3,
    dbom4,
    dbom5,
    dbom6,
    dbom7
  );

  TDbEncodingW = (
    dbwByOperand,
    dbw0,
    dbw1,
    dbwIgnored
  );

  TDbVectorLength = (
    dbvlNone,
    dbvl128,
    dbvl256,
    dbvl512,
    dbvlIgnored
  );

  TRexWPolicy = (
    rwNever,
    rwByResolvedGpWidth,
    rwForce
  );

  TLegacy66Policy = (
    p66Never,
    p66ByResolvedGpWidth,
    p66ForceOperandSize,
    p66MandatoryOpcode
  );

  TModRMKind = (
    mkNone,
    mkFromOperands,
    mkFixedRegField,
    mkIgnoredRegCanonicalZero,
    mkFixedByte
  );

  TDbFixupKind = (
    dfkNone,
    dfkRelative8,
    dfkRelative32
  );

  TOperandAccess = (
    oaNone,
    oaRead,
    oaWrite,
    oaWritePartial,
    oaReadWrite,
    oaReadWritePartial
  );

  TDbRegClass = (
    rcNone,
    rcGp8Any,
    rcGp8Lo,
    rcGp8Hi,
    rcGp16,
    rcGp32,
    rcGp64,
    rcVec128,
    rcVec256,
    rcVec512
  );

  TDbMemClass = (
    mcNone,
    mcUnspecified,
    mc8,
    mc16,
    mc32,
    mc64,
    mc128,
    mc256,
    mc512
  );

  TImmKind = (
    ikNone,
    ikRaw8,
    ikSigned8,
    ikUnsigned8,
    ikRaw16,
    ikUnsigned16,
    ikRaw32,
    ikSigned32,
    ikUnsigned32,
    ikRaw64
  );

  TNativeSupport = (
    nsSourceOnly,
    nsPartial,
    nsSupported
  );

  TNativeRestriction = (
    nrNone,
    nrMemorySourceOnly,
    nrRegisterSourceOnly,
    nrRegisterDestinationOnly,
    nrNoMemoryImmediate,
    nrSignedImm32For64Bit,
    nrBswap64Only,
    nrNativeConditionSubset,
    nrNoRelative8Fixup,
    nrNoIndirectJmpApi,
    nrNoSyscallBuilderApi,
    nrRotateRegisterImmediateOnly,
    nrShiftCount0To63,
    nrExplicitMemorySizeRequired,
    nrStackMemory64OrUnspecified,
    nrNotExposed
  );

  TNativeCanonicalization = (
    ncNone,
    ncLea16Uses66,
    ncSetccRegFieldZero,
    ncPushImmediateShortest,
    ncNativeMultiByteNop
  );

const
  // TDbOperandSpec.Kinds bits.
  DB_OK_REG = $01;
  DB_OK_MEM = $02;
  DB_OK_IMM = $04;
  DB_OK_REL = $08;

  // TDbOperandSpec.Flags bits.
  DB_OF_COMMUTATIVE        = $01;
  DB_OF_CONDITIONAL_ACCESS = $02;

  // TDbOperandSpec.FixedFlags bits.
  DB_FO_HAS_REG      = $01;
  DB_FO_IS_IMPLICIT  = $02;
  DB_FO_HAS_IMMEDIATE= $04;

  // CategoryMask bits. category and extension deliberately remain independent.
  DB_CAT_GP     = $0001;
  DB_CAT_GP_EXT = $0002;
  DB_CAT_AVX512 = $0004;
  DB_CAT_SIMD   = $0008;

  // ExtensionMask bits.
  DB_EXT_CMOV   = $0001;
  DB_EXT_POPCNT = $0002;
  DB_EXT_RDTSC  = $0004;
  DB_EXT_RDTSCP = $0008;
  DB_EXT_SSE    = $0010;
  DB_EXT_SSE2   = $0020;
  DB_EXT_I486     = $0040;
  DB_EXT_LAHFSAHF = $0080;
  DB_EXT_XSAVE    = $0100;
  DB_EXT_CET_IBT    = $00000200;
  DB_EXT_CMPXCHG8B   = $00000400;
  DB_EXT_CMPXCHG16B  = $00000800;
  DB_EXT_CLFLUSH      = $00001000;
  DB_EXT_CLFLUSHOPT   = $00002000;
  DB_EXT_CLWB         = $00004000;
  DB_EXT_FSGSBASE     = $00008000;
  DB_EXT_OSPKE        = $00010000;
  DB_EXT_PREFETCHW    = $00020000;
  DB_EXT_PREFETCHWT1  = $00040000;
  DB_EXT_RDPID        = $00080000;
  DB_EXT_RDRAND       = $00100000;
  DB_EXT_RDSEED       = $00200000;
  DB_EXT_SERIALIZE    = $00400000;
  DB_EXT_ADX          = $08000000;
  DB_EXT_APX_F        = $10000000;
  DB_EXT_AVX512_BW    = $20000000;

  // AllowedOptionsMask bits.
  DB_AO_LOCK       = $0001;
  DB_AO_REP        = $0002;
  DB_AO_REPNE      = $0004;
  DB_AO_REP_IGNORE = $0008;
  DB_AO_XACQUIRE   = $0010;
  DB_AO_XRELEASE   = $0020;
  DB_AO_BND        = $0040;
  DB_AO_ILOCK      = $0080;

  DB_EF_EVEX_MASK       = $00000001;
  DB_EF_EVEX_ZERO       = $00000002;
  DB_EF_EVEX_B          = $00000004;
  DB_EF_EVEX_RC         = $00000008;
  DB_EF_EVEX_NF         = $00000010;
  DB_EF_EVEX_ND         = $00000020;
  DB_EF_EVEX_U          = $00000040;
  DB_EF_APX_LEGACY      = $00000080;
  DB_EF_APX_VEX         = $00000100;
  DB_EF_EVEX_RC_SHIFT   = 9;
  DB_EF_EVEX_RC_MASK    = $00000600;
  DB_EF_EVEX_SAE        = $00000800;
  DB_EF_ALL             = $00000FFF;

type
  /// <summary>
  /// Concrete operand specification. Grouped AsmJit rv/ry/mv/my/immv forms
  /// are expanded by the generator before reaching this table.
  /// </summary>
  TDbOperandSpec = record
    Kinds         : Byte;
    RegClass      : TDbRegClass;
    MemClass      : TDbMemClass;
    RawAccess     : TOperandAccess;
    ExpandedAccess: TOperandAccess;
    Flags         : Byte;

    FixedFlags    : Byte;
    FixedRegID    : Byte;      // ordinal TRegID; only valid with DB_FO_HAS_REG
    FixedRegType  : TRegType;
    FixedImm      : Int64;     // only valid with DB_FO_HAS_IMMEDIATE

    ImmKind       : TImmKind;
    RelBytes      : Byte;
  end;
  PDbOperandSpec = ^TDbOperandSpec;

  /// <summary>
  /// Fully static, normalized encoding descriptor. String diagnostics are held
  /// in parallel generated arrays to keep the hot descriptor record compact.
  /// </summary>
  TEncodingDescriptor = record
    MnemonicIndex          : Word;
    SourceRecordIndex      : Word;
    SourceArch             : TSourceArch;
    CategoryMask           : Word;
    ExtensionMask          : Cardinal;
    AllowedOptionsMask     : Word;
    SourceTag              : TEncodingForm;
    SourceAlt              : Boolean;
    ExpandedWidth          : Byte;  // 0, 16, 32, 64

    OpcodeMap              : TOpcodeMap;
    Opcode                 : Byte;
    OpcodePlusReg          : Boolean;
    MandatoryPrefix        : TMandatoryPrefix;
    Raw66                  : Boolean;
    Raw67                  : Boolean;
    RexWPolicy             : TRexWPolicy;
    Legacy66Policy         : TLegacy66Policy;

    ModRMKind              : TModRMKind;
    ModRegOperandIdx       : ShortInt;
    ModRmOperandIdx        : ShortInt;
    FixedRegValue          : Byte;
    FixedModRMByte         : Byte;
    OpcodeRegOperandIdx    : ShortInt;

    ImmediateOperandIdx    : ShortInt;
    ImmKind                : TImmKind;
    ImmediateBytes         : Byte;
    ImmediateOperandIdx2   : ShortInt;
    ImmKind2               : TImmKind;
    ImmediateBytes2        : Byte;
    HasFixup               : Boolean;
    FixupKind              : TDbFixupKind;
    FixupOperandIdx        : ShortInt;

    OperandStart           : Word;
    OperandCount           : Byte;

    NativeSupport          : TNativeSupport;
    NativeRestriction      : TNativeRestriction;
    NativeCanonicalization : TNativeCanonicalization;
  end;
  PEncodingDescriptor = ^TEncodingDescriptor;

  TDbEncodingInfo = record
    Family             : TDbEncodingFamily;
    ExplicitPrefix     : TDbExplicitPrefix;
    OpcodeMap          : TDbOpcodeMapEx;
    MandatoryPrefix    : TMandatoryPrefix;
    W                  : TDbEncodingW;
    VectorLength       : TDbVectorLength;
    VvvvOperandIdx     : ShortInt;
    MaskOperandIdx     : ShortInt;
    TupleScale         : Byte;
    Flags              : Cardinal;
    class function Legacy(AMap: TDbOpcodeMapEx; APrefix: TMandatoryPrefix; AW: TDbEncodingW): TDbEncodingInfo; static;
    class function Rex2(AMap: TDbOpcodeMapEx; APrefix: TMandatoryPrefix; AW: TDbEncodingW): TDbEncodingInfo; static;
    class function Vex(AMap: TDbOpcodeMapEx; APrefix: TMandatoryPrefix; AW: TDbEncodingW; ALength: TDbVectorLength; AVvvvOperandIdx: Integer = -1): TDbEncodingInfo; static;
    class function Evex(AMap: TDbOpcodeMapEx; APrefix: TMandatoryPrefix; AW: TDbEncodingW; ALength: TDbVectorLength; AVvvvOperandIdx: Integer = -1; AMaskOperandIdx: Integer = -1; ATupleScale: Integer = 0; AFlags: Cardinal = 0): TDbEncodingInfo; static;
    function EffectivePrefix: TDbEffectivePrefix;
    function HasFlag(AFlag: Cardinal): Boolean;
    procedure Validate(AOperandCount: Integer);
  end;

  TInstructionDb = class sealed
  public
    class function SourceSha256: string; static;
    class function FormCount: Integer; static;
    class function MnemonicCount: Integer; static;
    class function MnemonicName(MnemonicIndex: Integer): string; static;
    class function MnemonicIndexOf(const Mnemonic: string): Integer; static;
    class function MnemonicFormCount(MnemonicIndex: Integer): Integer; static;
    class function MnemonicFormIndex(MnemonicIndex, Position: Integer): Integer; static;
    class function SourceSignature(FormIndex: Integer): string; static;
    class function SourceEncoding(FormIndex: Integer): string; static;
    class function EncodingInfo(FormIndex: Integer): TDbEncodingInfo; static;
    class function Form(FormIndex: Integer): PEncodingDescriptor; static;
    class function Operand(FormIndex, OperandIndex: Integer): PDbOperandSpec; static;
    class function FindFirst(const Mnemonic: string; out FormIndex: Integer): Boolean; static;
    class function FindNext(const Mnemonic: string; var FormIndex: Integer): Boolean; static;
    class procedure ValidateGeneratedDb; static;
  end;

implementation

uses
  NativeAsm.InstructionDB.Generated;

function IsTupleScaleValid(AValue: Integer): Boolean;
begin
  Result := AValue in [0, 1, 2, 4, 8, 16, 32, 64];
end;

procedure CheckOperandIndex(AIndex, AOperandCount: Integer; const AName: string);
begin
  if (AIndex < -1) or (AIndex >= AOperandCount) then
    raise EInvalidOpException.CreateFmt('%s operand index %d is out of range for %d operands', [AName, AIndex, AOperandCount]);
end;

class function TDbEncodingInfo.Legacy(AMap: TDbOpcodeMapEx; APrefix: TMandatoryPrefix; AW: TDbEncodingW): TDbEncodingInfo;
begin
  Result := Default(TDbEncodingInfo);
  Result.Family := dbefLegacy;
  Result.ExplicitPrefix := dbepAuto;
  Result.OpcodeMap := AMap;
  Result.MandatoryPrefix := APrefix;
  Result.W := AW;
  Result.VectorLength := dbvlNone;
  Result.VvvvOperandIdx := -1;
  Result.MaskOperandIdx := -1;
end;

class function TDbEncodingInfo.Rex2(AMap: TDbOpcodeMapEx; APrefix: TMandatoryPrefix; AW: TDbEncodingW): TDbEncodingInfo;
begin
  Result := Legacy(AMap, APrefix, AW);
  Result.ExplicitPrefix := dbepRex2;
end;

class function TDbEncodingInfo.Vex(AMap: TDbOpcodeMapEx; APrefix: TMandatoryPrefix; AW: TDbEncodingW; ALength: TDbVectorLength; AVvvvOperandIdx: Integer): TDbEncodingInfo;
begin
  if (AVvvvOperandIdx < -1) or (AVvvvOperandIdx > High(ShortInt)) then raise EArgumentOutOfRangeException.Create('vvvv operand index');
  Result := Default(TDbEncodingInfo);
  Result.Family := dbefVex;
  Result.ExplicitPrefix := dbepVex;
  Result.OpcodeMap := AMap;
  Result.MandatoryPrefix := APrefix;
  Result.W := AW;
  Result.VectorLength := ALength;
  Result.VvvvOperandIdx := ShortInt(AVvvvOperandIdx);
  Result.MaskOperandIdx := -1;
end;

class function TDbEncodingInfo.Evex(AMap: TDbOpcodeMapEx; APrefix: TMandatoryPrefix; AW: TDbEncodingW; ALength: TDbVectorLength; AVvvvOperandIdx, AMaskOperandIdx, ATupleScale: Integer; AFlags: Cardinal): TDbEncodingInfo;
begin
  if (AVvvvOperandIdx < -1) or (AVvvvOperandIdx > High(ShortInt)) then raise EArgumentOutOfRangeException.Create('vvvv operand index');
  if (AMaskOperandIdx < -1) or (AMaskOperandIdx > High(ShortInt)) then raise EArgumentOutOfRangeException.Create('mask operand index');
  if (ATupleScale < 0) or (ATupleScale > High(Byte)) then raise EArgumentOutOfRangeException.Create('tuple scale');
  Result := Default(TDbEncodingInfo);
  Result.Family := dbefEvex;
  Result.ExplicitPrefix := dbepEvex;
  Result.OpcodeMap := AMap;
  Result.MandatoryPrefix := APrefix;
  Result.W := AW;
  Result.VectorLength := ALength;
  Result.VvvvOperandIdx := ShortInt(AVvvvOperandIdx);
  Result.MaskOperandIdx := ShortInt(AMaskOperandIdx);
  Result.TupleScale := Byte(ATupleScale);
  Result.Flags := AFlags;
end;

function TDbEncodingInfo.EffectivePrefix: TDbEffectivePrefix;
begin
  case ExplicitPrefix of
    dbepRex2: Exit(dbpRex2);
    dbepVex: Exit(dbpVex);
    dbepEvex: Exit(dbpEvex);
  end;
  case Family of
    dbefLegacy: Result := dbpLegacyRex;
    dbefVex: Result := dbpVex;
  else
    Result := dbpEvex;
  end;
end;

function TDbEncodingInfo.HasFlag(AFlag: Cardinal): Boolean;
begin
  Result := (Flags and AFlag) <> 0;
end;

procedure TDbEncodingInfo.Validate(AOperandCount: Integer);
var
  ApxLegacy, ApxVex: Boolean;
begin
  if AOperandCount < 0 then raise EArgumentOutOfRangeException.Create('Operand count');
  CheckOperandIndex(VvvvOperandIdx, AOperandCount, 'vvvv');
  CheckOperandIndex(MaskOperandIdx, AOperandCount, 'mask');
  if not IsTupleScaleValid(TupleScale) then raise EInvalidOpException.CreateFmt('Invalid compressed displacement tuple scale %d', [TupleScale]);
  if MandatoryPrefix = mpNP then
    if Family <> dbefLegacy then raise EInvalidOpException.Create('NP source marker is valid only for legacy encoding');

  if (Flags and not DB_EF_ALL) <> 0 then raise EInvalidOpException.CreateFmt('Unknown encoding flags $%.8x', [Flags and not DB_EF_ALL]);
  ApxLegacy := HasFlag(DB_EF_APX_LEGACY);
  ApxVex := HasFlag(DB_EF_APX_VEX);
  if ApxLegacy and ApxVex then raise EInvalidOpException.Create('APX legacy and APX-promoted VEX modes are mutually exclusive');
  if HasFlag(DB_EF_EVEX_RC) then
  begin
    if (Family <> dbefEvex) or ApxLegacy or ApxVex or (VectorLength <> dbvl512) or not HasFlag(DB_EF_EVEX_B) then
      raise EInvalidOpException.Create('Embedded rounding requires vector EVEX.512 with EVEX.b');
  end
  else if (Flags and DB_EF_EVEX_RC_MASK) <> 0 then
    raise EInvalidOpException.Create('Rounding control bits require embedded rounding');

  if HasFlag(DB_EF_EVEX_SAE) then
  begin
    if (Family <> dbefEvex) or ApxLegacy or ApxVex or (VectorLength <> dbvl512) or not HasFlag(DB_EF_EVEX_B) or HasFlag(DB_EF_EVEX_RC) then
      raise EInvalidOpException.Create('Standalone SAE requires vector EVEX.512 with EVEX.b and without rounding control');
  end;

  case Family of
    dbefLegacy:
      begin
        if not (ExplicitPrefix in [dbepAuto, dbepRex2]) then raise EInvalidOpException.Create('Legacy encoding can use only automatic REX or explicit REX2');
        if (ExplicitPrefix = dbepRex2) and not (OpcodeMap in [dbom0, dbom1]) then raise EInvalidOpException.Create('REX2 supports opcode map 0 or 1');
        if (VectorLength <> dbvlNone) or (VvvvOperandIdx >= 0) or (MaskOperandIdx >= 0) or (TupleScale <> 0) or (Flags <> 0) then
          raise EInvalidOpException.Create('Legacy/REX2 encoding contains vector/EVEX metadata');
      end;
    dbefVex:
      begin
        if not (ExplicitPrefix in [dbepAuto, dbepVex]) then raise EInvalidOpException.Create('VEX form has incompatible explicit prefix');
        if not (OpcodeMap in [dbom1, dbom2, dbom3]) then raise EInvalidOpException.Create('VEX form requires opcode map 1..3');
        if not (VectorLength in [dbvl128, dbvl256, dbvlIgnored]) then raise EInvalidOpException.Create('VEX form has invalid vector length policy');
        if (MaskOperandIdx >= 0) or (TupleScale <> 0) or (Flags <> 0) then raise EInvalidOpException.Create('VEX form contains EVEX-only metadata');
      end;
    dbefEvex:
      begin
        if not (ExplicitPrefix in [dbepAuto, dbepEvex]) then raise EInvalidOpException.Create('EVEX form has incompatible explicit prefix');
        if ApxLegacy then
        begin
          if OpcodeMap <> dbom4 then raise EInvalidOpException.Create('APX legacy EVEX form requires opcode map 4');
          if VectorLength <> dbvlNone then raise EInvalidOpException.Create('APX legacy EVEX form has no vector length');
        end
        else if ApxVex then
        begin
          if not (OpcodeMap in [dbom1, dbom2, dbom3]) then raise EInvalidOpException.Create('APX-promoted VEX form requires opcode map 1..3');
          if not (VectorLength in [dbvlNone, dbvl128, dbvl256, dbvlIgnored]) then raise EInvalidOpException.Create('APX-promoted VEX form has invalid length policy');
          if HasFlag(DB_EF_EVEX_ND) then raise EInvalidOpException.Create('APX-promoted VEX form cannot use NDD');
        end
        else
        begin
          if HasFlag(DB_EF_EVEX_ND) or HasFlag(DB_EF_EVEX_NF) then raise EInvalidOpException.Create('Vector EVEX form cannot use APX ND/NF flags');
          if OpcodeMap in [dbom0, dbom4] then raise EInvalidOpException.Create('Vector EVEX form requires opcode map 1..3 or 5..7');
          if not (VectorLength in [dbvl128, dbvl256, dbvl512, dbvlIgnored]) then raise EInvalidOpException.Create('EVEX form has invalid vector length policy');
        end;
      end;
  end;
end;

class function TInstructionDb.SourceSha256: string;
begin
  Result := CInstructionDbSourceSha256;
end;

class function TInstructionDb.FormCount: Integer;
begin
  Result := CInstructionFormCount;
end;

class function TInstructionDb.MnemonicCount: Integer;
begin
  Result := CInstructionMnemonicCount;
end;

class function TInstructionDb.MnemonicName(MnemonicIndex: Integer): string;
begin
  if (MnemonicIndex < 0) or (MnemonicIndex >= CInstructionMnemonicCount) then
    raise EArgumentOutOfRangeException.CreateFmt(
      'Instruction DB mnemonic index %d is out of range', [MnemonicIndex]);
  Result := CInstructionMnemonicNames[MnemonicIndex];
end;

class function TInstructionDb.MnemonicIndexOf(const Mnemonic: string): Integer;
var
  Lo, Hi, Mid, C, I: Integer;
begin
  Lo := 0;
  Hi := CInstructionLegacyMnemonicCount - 1;
  while Lo <= Hi do
  begin
    Mid := Lo + ((Hi - Lo) shr 1);
    C := CompareText(CInstructionMnemonicNames[Mid], Mnemonic);
    if C = 0 then Exit(Mid);
    if C < 0 then Lo := Mid + 1 else Hi := Mid - 1;
  end;
  for I := CInstructionLegacyMnemonicCount to CInstructionMnemonicCount - 1 do
    if SameText(CInstructionMnemonicNames[I], Mnemonic) then Exit(I);
  Result := -1;
end;

class function TInstructionDb.MnemonicFormCount(MnemonicIndex: Integer): Integer;
begin
  if (MnemonicIndex < 0) or (MnemonicIndex >= CInstructionMnemonicCount) then
    raise EArgumentOutOfRangeException.CreateFmt(
      'Instruction DB mnemonic index %d is out of range', [MnemonicIndex]);
  Result := CInstructionMnemonicFormCount[MnemonicIndex];
end;

class function TInstructionDb.MnemonicFormIndex(MnemonicIndex,
  Position: Integer): Integer;
var
  Start, Count: Integer;
begin
  if (MnemonicIndex < 0) or (MnemonicIndex >= CInstructionMnemonicCount) then
    raise EArgumentOutOfRangeException.CreateFmt(
      'Instruction DB mnemonic index %d is out of range', [MnemonicIndex]);
  Start := CInstructionMnemonicFormStart[MnemonicIndex];
  Count := CInstructionMnemonicFormCount[MnemonicIndex];
  if (Position < 0) or (Position >= Count) then
    raise EArgumentOutOfRangeException.CreateFmt(
      'Instruction DB form position %d is out of range for mnemonic %d',
      [Position, MnemonicIndex]);
  Result := CInstructionFormOrder[Start + Position];
end;

class function TInstructionDb.SourceSignature(FormIndex: Integer): string;
begin
  if (FormIndex < 0) or (FormIndex >= CInstructionFormCount) then
    raise EArgumentOutOfRangeException.CreateFmt(
      'Instruction DB form index %d is out of range', [FormIndex]);
  Result := CInstructionSourceSignatures[FormIndex];
end;

class function TInstructionDb.SourceEncoding(FormIndex: Integer): string;
begin
  if (FormIndex < 0) or (FormIndex >= CInstructionFormCount) then
    raise EArgumentOutOfRangeException.CreateFmt(
      'Instruction DB form index %d is out of range', [FormIndex]);
  Result := CInstructionSourceOps[FormIndex];
end;

class function TInstructionDb.EncodingInfo(FormIndex: Integer): TDbEncodingInfo;
var
  D: PEncodingDescriptor;
  M: TDbOpcodeMapEx;
  W: TDbEncodingW;
begin
  D := Form(FormIndex);
  if FormIndex >= CInstructionLegacyFormCount then
  begin
    Result := CInstructionExtendedEncodingInfos[FormIndex - CInstructionLegacyFormCount];
    Result.Validate(D^.OperandCount);
    Exit;
  end;
  case D^.OpcodeMap of
    omPrimary: M := dbom0;
    om0F: M := dbom1;
    om0F38: M := dbom2;
  else
    M := dbom3;
  end;
  case D^.RexWPolicy of
    rwByResolvedGpWidth: W := dbwByOperand;
    rwForce: W := dbw1;
  else
    W := dbw0;
  end;
  Result := TDbEncodingInfo.Legacy(M, D^.MandatoryPrefix, W);
  Result.Validate(D^.OperandCount);
end;

class function TInstructionDb.Form(FormIndex: Integer): PEncodingDescriptor;
begin
  if (FormIndex < 0) or (FormIndex >= CInstructionFormCount) then
    raise EArgumentOutOfRangeException.CreateFmt(
      'Instruction DB form index %d is out of range', [FormIndex]);
  Result := @CInstructionForms[FormIndex];
end;

class function TInstructionDb.Operand(FormIndex, OperandIndex: Integer): PDbOperandSpec;
var
  D: PEncodingDescriptor;
  I: Integer;
begin
  D := Form(FormIndex);
  if (OperandIndex < 0) or (OperandIndex >= D^.OperandCount) then
    raise EArgumentOutOfRangeException.CreateFmt(
      'Instruction DB operand index %d is out of range for form %d',
      [OperandIndex, FormIndex]);
  I := D^.OperandStart + OperandIndex;
  Result := @CInstructionOperands[I];
end;

class function TInstructionDb.FindFirst(const Mnemonic: string;
  out FormIndex: Integer): Boolean;
var
  M: Integer;
begin
  M := MnemonicIndexOf(Mnemonic);
  if (M < 0) or (CInstructionMnemonicFormCount[M] = 0) then
  begin
    FormIndex := -1;
    Exit(False);
  end;
  FormIndex := CInstructionFormOrder[CInstructionMnemonicFormStart[M]];
  Result := True;
end;

class function TInstructionDb.FindNext(const Mnemonic: string;
  var FormIndex: Integer): Boolean;
var
  M, P, Start, Count: Integer;
begin
  M := MnemonicIndexOf(Mnemonic);
  if M < 0 then
  begin
    FormIndex := -1;
    Exit(False);
  end;
  Start := CInstructionMnemonicFormStart[M];
  Count := CInstructionMnemonicFormCount[M];
  for P := 0 to Count - 2 do
    if CInstructionFormOrder[Start + P] = FormIndex then
    begin
      FormIndex := CInstructionFormOrder[Start + P + 1];
      Exit(True);
    end;
  FormIndex := -1;
  Result := False;
end;

class procedure TInstructionDb.ValidateGeneratedDb;
var
  I, J, EndOperand: Integer;
  D: PEncodingDescriptor;
begin
  if CInstructionExtendedEncodingInfoCount <> CInstructionFormCount - CInstructionLegacyFormCount then
    raise EInvalidOpException.Create('Instruction DB extended encoding metadata count mismatch');

  // CInstructionFormCount and CInstructionMnemonicCount are compile-time
  // constants; a <= 0 check would always be false.  The loop bounds below
  // already cover the empty-table case by iterating zero times.

  for I := 0 to CInstructionMnemonicCount - 1 do
  begin
    if CInstructionMnemonicFormStart[I] + CInstructionMnemonicFormCount[I] >
       CInstructionFormCount then
      raise EInvalidOpException.CreateFmt(
        'Instruction DB mnemonic %d form range is out of bounds', [I]);
    for J := 0 to CInstructionMnemonicFormCount[I] - 1 do
      if CInstructionForms[CInstructionFormOrder[
           CInstructionMnemonicFormStart[I] + J]].MnemonicIndex <> I then
        raise EInvalidOpException.CreateFmt(
          'Instruction DB mnemonic %d index table points to the wrong form', [I]);
  end;

  for I := 0 to CInstructionFormCount - 1 do
  begin
    D := @CInstructionForms[I];
    if D^.MnemonicIndex >= CInstructionMnemonicCount then
      raise EInvalidOpException.CreateFmt(
        'Instruction DB form %d has invalid MnemonicIndex %d', [I, D^.MnemonicIndex]);

    EndOperand := D^.OperandStart + D^.OperandCount;
    if EndOperand > CInstructionOperandCount then
      raise EInvalidOpException.CreateFmt(
        'Instruction DB form %d operand span [%d..%d) is out of range',
        [I, D^.OperandStart, EndOperand]);

    // Index fields use ShortInt; -1 is the sentinel "not bound".
    // Only validate indices that are actually bound (>= 0).
    if ((D^.ModRegOperandIdx       >= 0) and (Integer(D^.ModRegOperandIdx)       >= Integer(D^.OperandCount))) or
       ((D^.ModRmOperandIdx        >= 0) and (Integer(D^.ModRmOperandIdx)        >= Integer(D^.OperandCount))) or
       ((D^.OpcodeRegOperandIdx    >= 0) and (Integer(D^.OpcodeRegOperandIdx)    >= Integer(D^.OperandCount))) or
       ((D^.ImmediateOperandIdx    >= 0) and (Integer(D^.ImmediateOperandIdx)    >= Integer(D^.OperandCount))) or
       ((D^.ImmediateOperandIdx2   >= 0) and (Integer(D^.ImmediateOperandIdx2)   >= Integer(D^.OperandCount))) or
       ((D^.FixupOperandIdx        >= 0) and (Integer(D^.FixupOperandIdx)        >= Integer(D^.OperandCount))) then
      raise EInvalidOpException.CreateFmt(
        'Instruction DB form %d contains an invalid operand binding', [I]);

    if D^.HasFixup and (D^.FixupKind = dfkNone) then
      raise EInvalidOpException.CreateFmt(
        'Instruction DB form %d has HasFixup but no FixupKind', [I]);
    if (not D^.HasFixup) and (D^.FixupKind <> dfkNone) then
      raise EInvalidOpException.CreateFmt(
        'Instruction DB form %d has FixupKind without HasFixup', [I]);

    for J := 0 to D^.OperandCount - 1 do
      if CInstructionOperands[D^.OperandStart + J].Kinds = 0 then
        raise EInvalidOpException.CreateFmt(
          'Instruction DB form %d operand %d has no accepted operand kind', [I, J]);

    EncodingInfo(I).Validate(D^.OperandCount);
  end;
end;

end.
