unit NativeAsm.Tests.InstructionEncoding;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.InstructionDB,
  NativeAsm.InstructionDB.Generated;

type
  TEncodingProc = reference to procedure;

  [TestFixture]
  TInstructionEncodingTests = class
  private
    procedure ExpectInvalid(const Proc: TEncodingProc);
    procedure ExpectRange(const Proc: TEncodingProc);
  public
    [Test] procedure CurrentDatabaseUsesLegacyFamily;
    [Test] procedure CurrentDatabaseMapsOpcodeMapAndWPolicy;
    [Test] procedure EffectivePrefixResolvesEncodingFamily;
    [Test] procedure Rex2AcceptsOnlyMapsZeroAndOne;
    [Test] procedure VexAcceptsMapsOneToThree;
    [Test] procedure EvexVectorAcceptsVectorMaps;
    [Test] procedure EvexApxLegacyRequiresMapFour;
    [Test] procedure EvexApxVexRequiresMapsOneToThree;
    [Test] procedure EvexTupleScaleIsValidated;
    [Test] procedure OperandBindingsAreValidated;
    [Test] procedure FamilySpecificMetadataIsRejected;
    [Test] procedure SourceNpMarkerRemainsLegacyOnly;
  end;

implementation

procedure ValidateInfo(const Info: TDbEncodingInfo; OperandCount: Integer);
begin
  Info.Validate(OperandCount);
end;

procedure TInstructionEncodingTests.ExpectInvalid(const Proc: TEncodingProc);
var
  Raised: Boolean;
begin
  Raised := False;
  try
    Proc;
  except
    on EInvalidOpException do Raised := True;
  end;
  Assert.IsTrue(Raised, 'EInvalidOpException expected');
end;

procedure TInstructionEncodingTests.ExpectRange(const Proc: TEncodingProc);
var
  Raised: Boolean;
begin
  Raised := False;
  try
    Proc;
  except
    on EArgumentOutOfRangeException do Raised := True;
  end;
  Assert.IsTrue(Raised, 'EArgumentOutOfRangeException expected');
end;

procedure TInstructionEncodingTests.CurrentDatabaseUsesLegacyFamily;
var
  I: Integer;
  E: TDbEncodingInfo;
begin
  for I := 0 to CInstructionLegacyFormCount - 1 do
  begin
    E := TInstructionDb.EncodingInfo(I);
    Assert.AreEqual(Integer(Ord(dbefLegacy)), Integer(Ord(E.Family)));
    Assert.AreEqual(Integer(Ord(dbpLegacyRex)), Integer(Ord(E.EffectivePrefix)));
    E.Validate(TInstructionDb.Form(I)^.OperandCount);
  end;
end;

procedure TInstructionEncodingTests.CurrentDatabaseMapsOpcodeMapAndWPolicy;
var
  I: Integer;
  D: PEncodingDescriptor;
  E: TDbEncodingInfo;
  ExpectedMap: TDbOpcodeMapEx;
  ExpectedW: TDbEncodingW;
begin
  for I := 0 to CInstructionLegacyFormCount - 1 do
  begin
    D := TInstructionDb.Form(I);
    E := TInstructionDb.EncodingInfo(I);
    case D^.OpcodeMap of
      omPrimary: ExpectedMap := dbom0;
      om0F: ExpectedMap := dbom1;
      om0F38: ExpectedMap := dbom2;
    else
      ExpectedMap := dbom3;
    end;
    case D^.RexWPolicy of
      rwByResolvedGpWidth: ExpectedW := dbwByOperand;
      rwForce: ExpectedW := dbw1;
    else
      ExpectedW := dbw0;
    end;
    Assert.AreEqual(Integer(Ord(ExpectedMap)), Integer(Ord(E.OpcodeMap)));
    Assert.AreEqual(Integer(Ord(ExpectedW)), Integer(Ord(E.W)));
    Assert.AreEqual(Integer(Ord(D^.MandatoryPrefix)), Integer(Ord(E.MandatoryPrefix)));
  end;
end;

procedure TInstructionEncodingTests.EffectivePrefixResolvesEncodingFamily;
var
  E: TDbEncodingInfo;
begin
  E := TDbEncodingInfo.Legacy(dbom0, mpNone, dbw0);
  Assert.AreEqual(Integer(Ord(dbpLegacyRex)), Integer(Ord(E.EffectivePrefix)));
  E := TDbEncodingInfo.Rex2(dbom1, mpNone, dbw1);
  Assert.AreEqual(Integer(Ord(dbpRex2)), Integer(Ord(E.EffectivePrefix)));
  E := TDbEncodingInfo.Vex(dbom2, mp66, dbwIgnored, dbvl256, 1);
  Assert.AreEqual(Integer(Ord(dbpVex)), Integer(Ord(E.EffectivePrefix)));
  E := TDbEncodingInfo.Evex(dbom1, mpF3, dbw0, dbvl512, 1, 2, 64, DB_EF_EVEX_MASK or DB_EF_EVEX_ZERO);
  Assert.AreEqual(Integer(Ord(dbpEvex)), Integer(Ord(E.EffectivePrefix)));
end;

procedure TInstructionEncodingTests.Rex2AcceptsOnlyMapsZeroAndOne;
var
  E: TDbEncodingInfo;
begin
  E := TDbEncodingInfo.Rex2(dbom0, mpNone, dbw1);
  E.Validate(2);
  E := TDbEncodingInfo.Rex2(dbom1, mp66, dbw0);
  E.Validate(2);
  ExpectInvalid(procedure begin ValidateInfo(TDbEncodingInfo.Rex2(dbom2, mpNone, dbw1), 2); end);
end;

procedure TInstructionEncodingTests.VexAcceptsMapsOneToThree;
var
  E: TDbEncodingInfo;
begin
  E := TDbEncodingInfo.Vex(dbom1, mpNone, dbw0, dbvl128, 1);
  E.Validate(3);
  E := TDbEncodingInfo.Vex(dbom3, mpF2, dbwIgnored, dbvl256, -1);
  E.Validate(2);
  ExpectInvalid(procedure begin ValidateInfo(TDbEncodingInfo.Vex(dbom0, mpNone, dbw0, dbvl128, -1), 2); end);
  ExpectInvalid(procedure begin ValidateInfo(TDbEncodingInfo.Vex(dbom1, mpNone, dbw0, dbvl512, -1), 2); end);
end;

procedure TInstructionEncodingTests.EvexVectorAcceptsVectorMaps;
var
  E: TDbEncodingInfo;
begin
  E := TDbEncodingInfo.Evex(dbom1, mp66, dbw0, dbvl512, 1, 3, 64, DB_EF_EVEX_MASK or DB_EF_EVEX_B);
  E.Validate(4);
  E := TDbEncodingInfo.Evex(dbom7, mpF3, dbw1, dbvl128, -1, -1, 0, 0);
  E.Validate(2);
  ExpectInvalid(procedure begin ValidateInfo(TDbEncodingInfo.Evex(dbom4, mpNone, dbw0, dbvl512), 2); end);
end;

procedure TInstructionEncodingTests.EvexApxLegacyRequiresMapFour;
var
  E: TDbEncodingInfo;
begin
  E := TDbEncodingInfo.Evex(dbom4, mpNone, dbw1, dbvlNone, 2, -1, 0, DB_EF_APX_LEGACY or DB_EF_EVEX_ND or DB_EF_EVEX_NF);
  E.Validate(3);
  Assert.IsTrue(E.HasFlag(DB_EF_APX_LEGACY));
  ExpectInvalid(procedure begin ValidateInfo(TDbEncodingInfo.Evex(dbom1, mpNone, dbw1, dbvlNone, 2, -1, 0, DB_EF_APX_LEGACY), 3); end);
  ExpectInvalid(procedure begin ValidateInfo(TDbEncodingInfo.Evex(dbom4, mpNone, dbw1, dbvl128, 2, -1, 0, DB_EF_APX_LEGACY), 3); end);
end;

procedure TInstructionEncodingTests.EvexApxVexRequiresMapsOneToThree;
var
  E: TDbEncodingInfo;
begin
  E := TDbEncodingInfo.Evex(dbom2, mpNone, dbw1, dbvlNone, 1, -1, 0, DB_EF_APX_VEX or DB_EF_EVEX_NF);
  E.Validate(3);
  ExpectInvalid(procedure begin ValidateInfo(TDbEncodingInfo.Evex(dbom4, mpNone, dbw1, dbvlNone, 1, -1, 0, DB_EF_APX_VEX), 3); end);
  ExpectInvalid(procedure begin ValidateInfo(TDbEncodingInfo.Evex(dbom2, mpNone, dbw1, dbvlNone, 1, -1, 0, DB_EF_APX_VEX or DB_EF_APX_LEGACY), 3); end);
end;

procedure TInstructionEncodingTests.EvexTupleScaleIsValidated;
var
  E: TDbEncodingInfo;
begin
  E := TDbEncodingInfo.Evex(dbom1, mpNone, dbw0, dbvl512, -1, -1, 32);
  E.Validate(2);
  ExpectInvalid(procedure begin ValidateInfo(TDbEncodingInfo.Evex(dbom1, mpNone, dbw0, dbvl512, -1, -1, 3), 2); end);
  ExpectRange(procedure begin TDbEncodingInfo.Evex(dbom1, mpNone, dbw0, dbvl512, -1, -1, 256); end);
end;

procedure TInstructionEncodingTests.OperandBindingsAreValidated;
var
  E: TDbEncodingInfo;
begin
  E := TDbEncodingInfo.Vex(dbom1, mpNone, dbw0, dbvl128, 2);
  E.Validate(3);
  ExpectInvalid(procedure begin ValidateInfo(TDbEncodingInfo.Vex(dbom1, mpNone, dbw0, dbvl128, 3), 3); end);
  E := TDbEncodingInfo.Evex(dbom1, mpNone, dbw0, dbvl512, 1, 2);
  E.Validate(3);
  ExpectInvalid(procedure begin ValidateInfo(TDbEncodingInfo.Evex(dbom1, mpNone, dbw0, dbvl512, 1, 3), 3); end);
  ExpectRange(procedure begin TDbEncodingInfo.Vex(dbom1, mpNone, dbw0, dbvl128, 128); end);
end;

procedure TInstructionEncodingTests.FamilySpecificMetadataIsRejected;
var
  E: TDbEncodingInfo;
begin
  E := TDbEncodingInfo.Legacy(dbom0, mpNone, dbw0);
  E.TupleScale := 4;
  ExpectInvalid(procedure begin E.Validate(2); end);
  E := TDbEncodingInfo.Vex(dbom1, mpNone, dbw0, dbvl128, -1);
  E.Flags := DB_EF_EVEX_MASK;
  ExpectInvalid(procedure begin E.Validate(2); end);
  E := TDbEncodingInfo.Evex(dbom1, mpNone, dbw0, dbvl512);
  E.ExplicitPrefix := dbepRex2;
  ExpectInvalid(procedure begin E.Validate(2); end);
  E := TDbEncodingInfo.Evex(dbom1, mpNone, dbw0, dbvl512);
  E.Flags := $80000000;
  ExpectInvalid(procedure begin E.Validate(2); end);
  E := TDbEncodingInfo.Evex(dbom2, mpNone, dbw1, dbvlNone, 1, -1, 0, DB_EF_APX_VEX or DB_EF_EVEX_ND);
  ExpectInvalid(procedure begin E.Validate(2); end);
end;

procedure TInstructionEncodingTests.SourceNpMarkerRemainsLegacyOnly;
var
  E: TDbEncodingInfo;
begin
  E := TDbEncodingInfo.Legacy(dbom0, mpNP, dbw0);
  E.Validate(1);
  E := TDbEncodingInfo.Vex(dbom1, mpNP, dbw0, dbvl128);
  ExpectInvalid(procedure begin E.Validate(1); end);
  E := TDbEncodingInfo.Evex(dbom1, mpNP, dbw0, dbvl128);
  ExpectInvalid(procedure begin E.Validate(1); end);
end;

initialization
  TDUnitX.RegisterTestFixture(TInstructionEncodingTests);

end.
