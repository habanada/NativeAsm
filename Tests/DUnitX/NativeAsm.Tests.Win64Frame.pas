unit NativeAsm.Tests.Win64Frame;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.Types,
  NativeAsm.Builder,
  NativeAsm.Extensions,
  NativeAsm.Functions.Win64,
  NativeAsm.Unwind.Win64;

type
  TWin64FrameAction = reference to procedure;

  [TestFixture]
  TWin64FrameTests = class
  private
    procedure CheckBytes(const Expected: array of Byte; const Actual: TBytes);
    procedure ExpectFrameError(const Action: TWin64FrameAction);
  public
    [Test] procedure EmptyLeafFrame;
    [Test] procedure CallsReserveShadowAndAlignment;
    [Test] procedure TwoGprsAddAlignmentPad;
    [Test] procedure XmmSaveRestore;
    [Test] procedure LocalsFollowShadowSpace;
    [Test] procedure FullFrameBytes;
    [Test] procedure ExecutesLocalRoundTrip;
    [Test] procedure RejectsInvalidNonvolatiles;
    [Test] procedure RejectsInvalidLocalAlignment;
    [Test] procedure RejectsStackProbeAndMutationAfterFinalize;
    [Test] procedure BuildsUnwindFromFramePlan;
    [Test] procedure RejectsIncompleteUnwindExport;
  end;

implementation

procedure TWin64FrameTests.CheckBytes(const Expected: array of Byte; const Actual: TBytes);
var
  I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Byte(Expected[I]), Byte(Actual[I]), Format('byte %d', [I]));
end;

procedure TWin64FrameTests.ExpectFrameError(const Action: TWin64FrameAction);
var
  Raised: Boolean;
begin
  Raised := False;
  try
    Action();
  except
    on EWin64FunctionFrameError do Raised := True;
  end;
  Assert.IsTrue(Raised);
end;

procedure TWin64FrameTests.EmptyLeafFrame;
var
  F: TWin64FunctionFrame;
  B: TAsmBuilder;
begin
  F := TWin64FunctionFrame.Create;
  B := TAsmBuilder.New;
  try
    F.EmitProlog(B);
    Assert.AreEqual(Integer(0), F.FixedStackSize);
    Assert.AreEqual(Integer(0), F.PrologSize);
    F.EmitEpilog(B);
    CheckBytes([$C3], B.Build);
  finally
    B.Free;
    F.Free;
  end;
end;

procedure TWin64FrameTests.CallsReserveShadowAndAlignment;
var
  F: TWin64FunctionFrame;
  B: TAsmBuilder;
begin
  F := TWin64FunctionFrame.Create;
  B := TAsmBuilder.New;
  try
    F.CallsOtherFunctions;
    F.EmitProlog(B);
    Assert.AreEqual(Integer(32), F.ShadowSpaceSize);
    Assert.AreEqual(Integer(40), F.FixedStackSize);
    F.EmitEpilog(B);
    CheckBytes([$48,$83,$EC,$28,$48,$83,$C4,$28,$C3], B.Build);
  finally
    B.Free;
    F.Free;
  end;
end;

procedure TWin64FrameTests.TwoGprsAddAlignmentPad;
var
  F: TWin64FunctionFrame;
  B: TAsmBuilder;
begin
  F := TWin64FunctionFrame.Create;
  B := TAsmBuilder.New;
  try
    F.PreserveGpr(ridRBX).PreserveGpr(ridRSI).PreserveGpr(ridRBX);
    F.EmitProlog(B);
    Assert.AreEqual(Integer(8), F.FixedStackSize);
    F.EmitEpilog(B);
    CheckBytes([$53,$56,$48,$83,$EC,$08,$48,$83,$C4,$08,$5E,$5B,$C3], B.Build);
  finally
    B.Free;
    F.Free;
  end;
end;

procedure TWin64FrameTests.XmmSaveRestore;
var
  F: TWin64FunctionFrame;
  B: TAsmBuilder;
begin
  F := TWin64FunctionFrame.Create;
  B := TAsmBuilder.New;
  try
    F.PreserveXmm(6).PreserveXmm(6);
    F.EmitProlog(B);
    Assert.AreEqual(Integer(0), F.XmmSaveOffset(6));
    Assert.AreEqual(Integer(24), F.FixedStackSize);
    F.EmitEpilog(B);
    CheckBytes([$48,$83,$EC,$18,$F3,$0F,$7F,$34,$24,$F3,$0F,$6F,$34,$24,$48,$83,$C4,$18,$C3], B.Build);
  finally
    B.Free;
    F.Free;
  end;
end;

procedure TWin64FrameTests.LocalsFollowShadowSpace;
var
  F: TWin64FunctionFrame;
  A, BSlot: TWin64StackSlot;
  M: TMemory;
begin
  F := TWin64FunctionFrame.Create;
  try
    F.CallsOtherFunctions;
    A := F.AddLocal(1, 1);
    BSlot := F.AddLocal(16, 16);
    F.FinalizeLayout;
    Assert.AreEqual(Integer(32), F.LocalOffset(A));
    Assert.AreEqual(Integer(48), F.LocalOffset(BSlot));
    Assert.AreEqual(Integer(72), F.FixedStackSize);
    M := F.LocalMemory(BSlot, sz128);
    Assert.AreEqual(Integer(48), M.Disp);
    Assert.AreEqual(Integer(Ord(sz128)), Integer(Ord(M.Size)));
  finally
    F.Free;
  end;
end;

procedure TWin64FrameTests.FullFrameBytes;
var
  F: TWin64FunctionFrame;
  B: TAsmBuilder;
  Slot: TWin64StackSlot;
begin
  F := TWin64FunctionFrame.Create;
  B := TAsmBuilder.New;
  try
    Slot := F.AddLocal(8, 8);
    F.CallsOtherFunctions.PreserveGpr(ridRBX).PreserveXmm(6);
    F.EmitProlog(B);
    Assert.AreEqual(Integer(32), F.LocalOffset(Slot));
    Assert.AreEqual(Integer(48), F.XmmSaveOffset(6));
    Assert.AreEqual(Integer(64), F.FixedStackSize);
    F.EmitEpilog(B);
    CheckBytes([$53,$48,$83,$EC,$40,$F3,$0F,$7F,$74,$24,$30,$F3,$0F,$6F,$74,$24,$30,$48,$83,$C4,$40,$5B,$C3], B.Build);
  finally
    B.Free;
    F.Free;
  end;
end;

procedure TWin64FrameTests.ExecutesLocalRoundTrip;
const
  CValue: UInt64 = $1122334455667788;
var
  F: TWin64FunctionFrame;
  B: TAsmBuilder;
  Slot: TWin64StackSlot;
  Code: TExecutableCode;
begin
  F := TWin64FunctionFrame.Create;
  B := TAsmBuilder.New;
  Code := nil;
  try
    Slot := F.AddLocal(8, 8);
    F.EmitProlog(B);
    B.Mov(F.LocalMemory(Slot, sz64), TOperand(RCX));
    B.Mov(TOperand(RAX), F.LocalMemory(Slot, sz64));
    F.EmitEpilog(B);
    Code := TExecutableCode.FromBuilder(B);
    Assert.AreEqual(UInt64(CValue), UInt64(Code.Run(CValue)));
  finally
    Code.Free;
    B.Free;
    F.Free;
  end;
end;

procedure TWin64FrameTests.RejectsInvalidNonvolatiles;
var
  F: TWin64FunctionFrame;
begin
  F := TWin64FunctionFrame.Create;
  try
    ExpectFrameError(procedure begin F.PreserveGpr(ridRAX); end);
    ExpectFrameError(procedure begin F.PreserveGpr(ridRSP); end);
    ExpectFrameError(procedure begin F.PreserveXmm(5); end);
    ExpectFrameError(procedure begin F.PreserveXmm(16); end);
  finally
    F.Free;
  end;
end;

procedure TWin64FrameTests.RejectsInvalidLocalAlignment;
var
  F: TWin64FunctionFrame;
begin
  F := TWin64FunctionFrame.Create;
  try
    ExpectFrameError(procedure begin F.AddLocal(0, 8); end);
    ExpectFrameError(procedure begin F.AddLocal(8, 3); end);
    ExpectFrameError(procedure begin F.AddLocal(8, 32); end);
  finally
    F.Free;
  end;
end;

procedure TWin64FrameTests.RejectsStackProbeAndMutationAfterFinalize;
var
  F: TWin64FunctionFrame;
begin
  F := TWin64FunctionFrame.Create;
  try
    F.AddLocal(4096, 16);
    ExpectFrameError(procedure begin F.FinalizeLayout; end);
  finally
    F.Free;
  end;
  F := TWin64FunctionFrame.Create;
  try
    F.AddLocal(8, 8);
    F.FinalizeLayout;
    ExpectFrameError(procedure begin F.AddLocal(8, 8); end);
    ExpectFrameError(procedure begin F.PreserveGpr(ridRBX); end);
    ExpectFrameError(procedure begin F.CallsOtherFunctions; end);
  finally
    F.Free;
  end;
end;

procedure TWin64FrameTests.BuildsUnwindFromFramePlan;
var
  F: TWin64FunctionFrame;
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  U: TWin64UnwindFunction;
  M: TBytes;
  R: TWin64RuntimeFunctionArray;
begin
  F := TWin64FunctionFrame.Create;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    B.Nop(2);
    F.AddLocal(8, 8);
    F.CallsOtherFunctions.PreserveGpr(ridRBX).PreserveXmm(6);
    F.EmitProlog(B);
    F.EmitEpilog(B);
    U := F.AddUnwindFunction(P);
    Assert.AreEqual(Cardinal(2), U.BeginOffset);
    Assert.AreEqual(Cardinal(25), U.EndOffset);
    Assert.AreEqual(Integer(11), U.PrologSize);
    P.Build(B.CodeSize, 28, M, R);
    CheckBytes([$01,$0B,$04,$00,$0B,$68,$03,$00,$05,$72,$01,$30], M);
    Assert.AreEqual(Integer(1), Integer(Length(R)));
    Assert.AreEqual(Cardinal(2), R[0].BeginAddress);
    Assert.AreEqual(Cardinal(25), R[0].EndAddress);
    Assert.AreEqual(Cardinal(28), R[0].UnwindData);
  finally
    P.Free;
    B.Free;
    F.Free;
  end;
end;

procedure TWin64FrameTests.RejectsIncompleteUnwindExport;
var
  F: TWin64FunctionFrame;
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
begin
  F := TWin64FunctionFrame.Create;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    ExpectFrameError(procedure begin F.AddUnwindFunction(P); end);
    F.EmitProlog(B);
    ExpectFrameError(procedure begin F.AddUnwindFunction(P); end);
    F.EmitEpilog(B);
    ExpectFrameError(procedure begin F.AddUnwindFunction(nil); end);
  finally
    P.Free;
    B.Free;
    F.Free;
  end;
end;

initialization
  TDUnitX.RegisterTestFixture(TWin64FrameTests);

end.
