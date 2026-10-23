unit NativeAsm.Tests.Unwind;

interface

uses
  DUnitX.TestFramework;

type
  [TestFixture]
  TNativeAsmUnwindTests = class
  public
    [Test] procedure MetadataMatchesClang;
    [Test] procedure EncodingBoundaries;
    [Test] procedure ValidationRejectsInvalid;
    [Test] procedure RuntimeLookupAndRemoval;
    [Test] procedure AllocatorRegistrationLifecycle;
    [Test] procedure MultipleFunctionsLookup;
    [Test] procedure ExceptionUnwindsThroughBody;
    [Test] procedure ExceptionUnwindsSavedNonVolatile;
    [Test] procedure ExceptionUnwindsStackOnly;
    [Test] procedure ExceptionUnwindsFromPartialProlog;
    [Test] procedure ExceptionHandlerMetadataAndLookup;
    [Test] procedure ExceptionHandlerBodyDispatch;
    [Test] procedure ExceptionHandlerContinueExecution;
    [Test] procedure ExceptionHandlerNestedFrames;
    [Test] procedure ExceptionHandlerNotCalledInProlog;
    [Test] procedure ExceptionHandlerMultipleFunctions;
    [Test] procedure ExceptionHandlerRegistrationStress;
    [Test] procedure ExceptionHandlerAllocatorLifecycle;
    [Test] procedure ExceptionHandlerLargeFrame;
    [Test] procedure ExceptionHandlerSavedNonVolatile;
    [Test] procedure ExceptionHandlerVirtualUnwindBodyAndEpilog;
    [Test] procedure ExceptionHandlerVirtualUnwindRestoresGpr;
    [Test] procedure UnwindHandlerMetadataAndLookup;
    [Test] procedure UnwindHandlerBodyCleanup;
    [Test] procedure UnwindHandlerNotCalledOnNormalReturn;
    [Test] procedure UnwindHandlerNestedFrames;
    [Test] procedure UnwindHandlerMultipleFunctions;
    [Test] procedure UnwindHandlerRegistrationStress;
    [Test] procedure UnwindHandlerDispatchStress;
    [Test] procedure UnwindHandlerAllocatorLifecycle;
    [Test] procedure UnwindHandlerLargeFrame;
    [Test] procedure UnwindHandlerSavedNonVolatile;
    [Test] procedure UnwindHandlerVirtualUnwindSelection;
    [Test] procedure ExceptionAndUnwindHandlerTwoPass;
    [Test] procedure ExceptionAndUnwindHandlerVirtualUnwindSelection;
    [Test] procedure ChainInfoMetadataMatchesClang;
    [Test] procedure ChainInfoRuntimeLookupAndRemoval;
    [Test] procedure ChainInfoNonContiguousLookup;
    [Test] procedure ChainInfoInheritedExceptionHandler;
    [Test] procedure ChainInfoInheritedUnwindHandler;
    [Test] procedure ChainInfoInheritedCombinedHandler;
    [Test] procedure ChainInfoNestedLevelsExceptionHandler;
    [Test] procedure ChainInfoGroupedSaveNonVolVirtualUnwind;
    [Test] procedure ChainInfoFramePointerVirtualUnwind;
    [Test] procedure ChainInfoVirtualUnwindInheritedHandler;
    [Test] procedure ChainInfoRegistrationStress;
    [Test] procedure ChainInfoRejectsLanguageHandler;
    [Test] procedure ChainInfoRejectsUnsupportedOperations;
    [Test] procedure ChainInfoRejectsForeignAndForwardTargets;
    [Test] procedure ChainInfoRejectsOverlappingSiblings;
    [Test] procedure ChainInfoMultipleShrinkWrapMetadata;
    [Test] procedure GrowableRegistrationGrowthAndRemoval;
    [Test] procedure GrowableRegistrationValidation;
    [Test] procedure GrowableCacheExecutionAndLookup;
    [Test] procedure GrowableCacheAppendLifetime;
    [Test] procedure GrowableCacheRegionRollover;
    [Test] procedure GrowableCacheExceptionHandler;
    [Test] procedure GrowableCacheUnwindHandler;
    [Test] procedure GrowableCacheCombinedHandler;
    [Test] procedure GrowableCacheChainInfo;
    [Test] procedure GrowableCacheStress;
    [Test] procedure GrowableCacheSmc;
    [Test] procedure GrowableCacheRejectsInvalidInput;
    [Test] procedure GrowableCacheInvalidatesOutstandingCode;
  end;

implementation

uses
  System.SysUtils,
  Winapi.Windows,
  NativeAsm.Types,
  NativeAsm.Builder,
  NativeAsm.JitAlloc,
  NativeAsm.Extensions,
  NativeAsm.Unwind.Win64,
  NativeAsm.Simd.Types,
  NativeAsm.Simd;

type
  EUnwindProbe = class(Exception);
  PPointerValue = ^Pointer;
  PTestExceptionRecord = ^TTestExceptionRecord;
  TTestExceptionRecord = record
    ExceptionCode: Cardinal;
    ExceptionFlags: Cardinal;
  end;
  PTestDispatcherContext = ^TTestDispatcherContext;
  TTestDispatcherContext = record
    ControlPc: UInt64;
    ImageBase: UInt64;
    FunctionEntry: PWin64RuntimeFunction;
    EstablisherFrame: UInt64;
    TargetIp: UInt64;
    ContextRecord: PContext;
    LanguageHandler: Pointer;
    HandlerData: Pointer;
  end;

const
  TestExceptionUnwindMask: Cardinal = $66;

var
  GHandlerCalls: Integer;
  GHandlerTagCount: Integer;
  GHandlerTags: array[0..31] of Byte;
  GHandlerImageBase: UInt64;
  GHandlerControlPc: UInt64;
  GHandlerEstablisherFrame: UInt64;
  GHandlerData: Pointer;
  GHandlerContinue: Boolean;
  GUnwindHandlerCalls: Integer;
  GUnwindSearchCalls: Integer;
  GUnwindPassCalls: Integer;
  GUnwindTagCount: Integer;
  GUnwindTags: array[0..127] of Byte;
  GUnwindFlagCount: Integer;
  GUnwindFlags: array[0..127] of Cardinal;
  GUnwindImageBase: UInt64;
  GUnwindControlPc: UInt64;
  GUnwindEstablisherFrame: UInt64;
  GUnwindHandlerData: Pointer;

function NativeRtlLookupFunctionEntry(ControlPc: UInt64; ImageBase: PUInt64; HistoryTable: Pointer): PWin64RuntimeFunction; stdcall; external 'kernel32.dll' name 'RtlLookupFunctionEntry';
function NativeRtlVirtualUnwind(HandlerType: Cardinal; ImageBase, ControlPc: UInt64; FunctionEntry: PWin64RuntimeFunction; ContextRecord: PContext; HandlerData: PPointerValue; EstablisherFrame: PUInt64; ContextPointers: Pointer): Pointer; stdcall; external 'kernel32.dll' name 'RtlVirtualUnwind';

function BytesHex(const B: TBytes): string;
const
  HexDigits: array[0..15] of Char = '0123456789ABCDEF';
var
  I: Integer;
begin
  SetLength(Result, Length(B) * 2);
  for I := 0 to High(B) do
  begin
    Result[I * 2 + 1] := HexDigits[B[I] shr 4];
    Result[I * 2 + 2] := HexDigits[B[I] and $F];
  end;
end;

procedure RaiseProbe;
begin
  raise EUnwindProbe.Create('nativeasm-unwind-probe');
end;

procedure ResetHandlerState;
begin
  GHandlerCalls := 0;
  GHandlerTagCount := 0;
  FillChar(GHandlerTags, SizeOf(GHandlerTags), 0);
  GHandlerImageBase := 0;
  GHandlerControlPc := 0;
  GHandlerEstablisherFrame := 0;
  GHandlerData := nil;
  GHandlerContinue := False;
  GUnwindHandlerCalls := 0;
  GUnwindSearchCalls := 0;
  GUnwindPassCalls := 0;
  GUnwindTagCount := 0;
  FillChar(GUnwindTags, SizeOf(GUnwindTags), 0);
  GUnwindFlagCount := 0;
  FillChar(GUnwindFlags, SizeOf(GUnwindFlags), 0);
  GUnwindImageBase := 0;
  GUnwindControlPc := 0;
  GUnwindEstablisherFrame := 0;
  GUnwindHandlerData := nil;
end;

function MakeHandlerData(Tag: Byte; Extra: Integer = 0): TBytes;
var
  I: Integer;
begin
  SetLength(Result, Extra + 1);
  Result[0] := Tag;
  for I := 1 to High(Result) do Result[I] := Byte(I);
end;

function ProbeExceptionHandler(ExceptionRecord: Pointer; EstablisherFrame: UInt64; ContextRecord, DispatcherContext: Pointer): Integer;
var
  D: PTestDispatcherContext;
  C: PContext;
begin
  Inc(GHandlerCalls);
  D := PTestDispatcherContext(DispatcherContext);
  if D <> nil then
  begin
    GHandlerImageBase := D^.ImageBase;
    GHandlerControlPc := D^.ControlPc;
    GHandlerEstablisherFrame := EstablisherFrame;
    GHandlerData := D^.HandlerData;
    if (D^.HandlerData <> nil) and (GHandlerTagCount <= High(GHandlerTags)) then
    begin
      GHandlerTags[GHandlerTagCount] := PByte(D^.HandlerData)^;
      Inc(GHandlerTagCount);
    end;
  end;
  if GHandlerContinue and (ContextRecord <> nil) then
  begin
    C := PContext(ContextRecord);
    Inc(C^.Rip, 2);
    Exit(0);
  end;
  Result := 1;
end;

function ProbeUnwindHandler(ExceptionRecord: Pointer; EstablisherFrame: UInt64; ContextRecord, DispatcherContext: Pointer): Integer;
var
  D: PTestDispatcherContext;
  Flags: Cardinal;
begin
  Inc(GUnwindHandlerCalls);
  Flags := 0;
  if ExceptionRecord <> nil then Flags := PTestExceptionRecord(ExceptionRecord)^.ExceptionFlags;
  if GUnwindFlagCount <= High(GUnwindFlags) then
  begin
    GUnwindFlags[GUnwindFlagCount] := Flags;
    Inc(GUnwindFlagCount);
  end;
  if (Flags and TestExceptionUnwindMask) <> 0 then Inc(GUnwindPassCalls) else Inc(GUnwindSearchCalls);
  D := PTestDispatcherContext(DispatcherContext);
  if D <> nil then
  begin
    GUnwindImageBase := D^.ImageBase;
    GUnwindControlPc := D^.ControlPc;
    GUnwindEstablisherFrame := EstablisherFrame;
    GUnwindHandlerData := D^.HandlerData;
    if (D^.HandlerData <> nil) and (GUnwindTagCount <= High(GUnwindTags)) then
    begin
      GUnwindTags[GUnwindTagCount] := PByte(D^.HandlerData)^;
      Inc(GUnwindTagCount);
    end;
  end;
  Result := 1;
end;

procedure EmitStandardFrame(B: TAsmBuilder; F: TWin64UnwindFunction; StackSize: Cardinal);
begin
  B.Push(RBP);
  F.PushNonVol(B.CodeSize, ridRBP);
  B.Mov(RBP, RSP);
  F.SetFrame(B.CodeSize, ridRBP, 0);
  B.Sub(RSP, Integer(StackSize));
  F.AllocStack(B.CodeSize, StackSize).EndProlog(B.CodeSize);
end;

procedure ExpectError(const Name: string; const Proc: TProc);
var
  Raised: Boolean;
begin
  Raised := False;
  try
    Proc;
  except
    on E: EWin64UnwindError do Raised := True;
  end;
  Assert.IsTrue(Raised, Name);
end;

procedure TNativeAsmUnwindTests.MetadataMatchesClang;
var
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  M: TBytes;
  R: TWin64RuntimeFunctionArray;
begin
  Assert.AreEqual(12, SizeOf(TWin64RuntimeFunction));
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0).EndFunction(15);
    F.PushNonVol(1, ridRBP).SetFrame(4, ridRBP, 0).AllocStack(8, 32).EndProlog(8);
    P.Build(15, 16, M, R);
    Assert.AreEqual('010803050832040301500000', BytesHex(M));
    Assert.AreEqual(NativeInt(1), Length(R));
    Assert.AreEqual(Cardinal(0), R[0].BeginAddress);
    Assert.AreEqual(Cardinal(15), R[0].EndAddress);
    Assert.AreEqual(Cardinal(16), R[0].UnwindData);
  finally
    P.Free;
  end;

  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0).EndFunction(8);
    F.AllocStack(7, 136).EndProlog(7);
    P.Build(8, 8, M, R);
    Assert.AreEqual('0107020007011100', BytesHex(M));
  finally
    P.Free;
  end;

  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0).EndFunction(17);
    F.SaveNonVol(8, ridRBX, $100000).SaveXmm128(16, 6, $100010).EndProlog(16);
    P.Build(17, 20, M, R);
    Assert.AreEqual('01100600106910001000083500001000', BytesHex(M));
  finally
    P.Free;
  end;

  P := TWin64UnwindPlan.Create;
  try
    P.AddFunction(0).EndFunction(1).EndProlog(0);
    P.Build(1, 4, M, R);
    Assert.AreEqual('01000000', BytesHex(M));
  finally
    P.Free;
  end;

  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0).EndFunction(18);
    F.AllocStack(4, 32).SaveNonVol(8, ridRBX, 0).SaveXmm128(13, 6, 0).EndProlog(13);
    P.Build(18, 20, M, R);
    Assert.AreEqual('010D05000D6800000834000004320000', BytesHex(M));
  finally
    P.Free;
  end;
end;

procedure TNativeAsmUnwindTests.EncodingBoundaries;
var
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  M: TBytes;
  R: TWin64RuntimeFunctionArray;

  procedure CheckAlloc(Size: Cardinal; const Expected: string);
  begin
    P := TWin64UnwindPlan.Create;
    try
      F := P.AddFunction(0).EndFunction(2);
      F.AllocStack(1, Size).EndProlog(1);
      P.Build(2, 4, M, R);
      Assert.AreEqual(Expected, BytesHex(M));
    finally
      P.Free;
    end;
  end;

begin
  CheckAlloc(8, '0101010001020000');
  CheckAlloc(128, '0101010001F20000');
  CheckAlloc(136, '0101020001011100');
  CheckAlloc($7FFF8, '010102000101FFFF');
  CheckAlloc($80000, '010103000111000008000000');
  CheckAlloc($FFFFFFF8, '010103000111F8FFFFFF0000');

  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0).EndFunction(2);
    F.SaveNonVol(1, ridRBX, $7FFF8).EndProlog(1);
    P.Build(2, 4, M, R);
    Assert.AreEqual('010102000134FFFF', BytesHex(M));
  finally
    P.Free;
  end;

  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0).EndFunction(2);
    F.SaveNonVol(1, ridRBX, $80000).EndProlog(1);
    P.Build(2, 4, M, R);
    Assert.AreEqual('010103000135000008000000', BytesHex(M));
  finally
    P.Free;
  end;

  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0).EndFunction(2);
    F.SaveXmm128(1, 6, $FFFF0).EndProlog(1);
    P.Build(2, 4, M, R);
    Assert.AreEqual('010102000168FFFF', BytesHex(M));
  finally
    P.Free;
  end;

  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0).EndFunction(2);
    F.SaveXmm128(1, 6, $100000).EndProlog(1);
    P.Build(2, 4, M, R);
    Assert.AreEqual('010103000169000010000000', BytesHex(M));
  finally
    P.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ValidationRejectsInvalid;
var
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  I: Integer;
  M: TBytes;
  R: TWin64RuntimeFunctionArray;
begin
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0).EndFunction(10);
    ExpectError('volatile push', procedure begin F.PushNonVol(1, ridRAX); end);
    ExpectError('bad stack alignment', procedure begin F.AllocStack(1, 20); end);
    ExpectError('volatile xmm', procedure begin F.SaveXmm128(1, 5, 16); end);
    ExpectError('bad frame offset', procedure begin F.SetFrame(1, ridRBP, 8); end);
    ExpectError('bad save alignment', procedure begin F.SaveNonVol(1, ridRBX, 4); end);
    ExpectError('large code offset', procedure begin F.PushNonVol(256, ridRBP); end);
    ExpectError('nil exception handler', procedure begin F.ExceptionHandler(nil, nil); end);
    F.ExceptionHandler(Pointer(@ProbeExceptionHandler), nil);
    ExpectError('duplicate exception handler', procedure begin F.ExceptionHandler(Pointer(@ProbeExceptionHandler), nil); end);
    ExpectError('duplicate cross-mode handler', procedure begin F.UnwindHandler(Pointer(@ProbeUnwindHandler), nil); end);
  finally
    P.Free;
  end;

  P := TWin64UnwindPlan.Create;
  try
    P.AddFunction(0).EndFunction(10).EndProlog(0);
    P.AddFunction(9).EndFunction(12).EndProlog(0);
    ExpectError('overlap', procedure begin P.Build(12, 12, M, R); end);
  finally
    P.Free;
  end;

  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0).EndFunction(100);
    for I := 1 to 86 do F.SaveNonVol(I, ridRBX, $80000 + Cardinal(I) * 8);
    F.EndProlog(86);
    ExpectError('slot overflow', procedure begin P.Build(100, 100, M, R); end);
  finally
    P.Free;
  end;

  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0).EndFunction(4);
    F.AllocStack(2, 32).EndProlog(1);
    ExpectError('operation beyond prolog', procedure begin P.Build(4, 4, M, R); end);
  finally
    P.Free;
  end;

  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0).EndFunction(4);
    F.SaveNonVol(1, ridRBX, 0).SetFrame(2, ridRBP, 0).EndProlog(2);
    ExpectError('save before frame', procedure begin P.Build(4, 4, M, R); end);
  finally
    P.Free;
  end;

  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0).EndFunction(4);
    F.AllocStack(1, 32);
    ExpectError('duplicate frame offset', procedure begin F.SetFrame(1, ridRBP, 0); end);
    F.SetFrame(2, ridRBP, 0).EndProlog(2);
    P.Build(4, 4, M, R);
  finally
    P.Free;
  end;

  P := TWin64UnwindPlan.Create;
  try
    P.AddFunction(0).EndFunction(1).EndProlog(0);
    ExpectError('metadata rva overflow', procedure begin P.Build(1, $FFFFFFFC, M, R); end);
  finally
    P.Free;
  end;
end;

procedure TNativeAsmUnwindTests.RuntimeLookupAndRemoval;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Address: UInt64;
  Metadata: TBytes;
begin
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    EmitStandardFrame(B, F, 32);
    B.Mov(RAX, 42).Epilog.Ret;
    F.EndFunction(B.CodeSize);
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Assert.IsTrue(Exe.HasUnwindInfo);
      Address := UInt64(NativeUInt(Exe.EntryPoint));
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Address + 8, @ImageBase, nil);
      Assert.IsTrue(Entry <> nil);
      Assert.AreEqual(Address, ImageBase);
      Assert.AreEqual(Cardinal(0), Entry^.BeginAddress);
      Assert.AreEqual(Cardinal(Exe.Size), Entry^.EndAddress);
      SetLength(Metadata, 12);
      Move(PByte(NativeUInt(Exe.EntryPoint) + Entry^.UnwindData)^, Metadata[0], Length(Metadata));
      Assert.AreEqual('010803050832040301500000', BytesHex(Metadata));
      Assert.AreEqual(UInt64(42), Exe.Run);
    finally
      Exe.Free;
    end;
    ImageBase := 0;
    Entry := NativeRtlLookupFunctionEntry(Address + 8, @ImageBase, nil);
    Assert.IsTrue(Entry = nil);
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.AllocatorRegistrationLifecycle;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Pool: TJitAllocator;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Address: UInt64;
begin
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  Pool := TJitAllocator.Create;
  Exe := nil;
  try
    F := P.AddFunction(0);
    EmitStandardFrame(B, F, 32);
    B.Mov(RAX, 42).Epilog.Ret;
    F.EndFunction(B.CodeSize);
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P, False, Pool);
    Address := UInt64(NativeUInt(Exe.EntryPoint));
    ImageBase := 0;
    Entry := NativeRtlLookupFunctionEntry(Address + 8, @ImageBase, nil);
    Assert.IsTrue(Entry <> nil);
    Assert.AreEqual(UInt64(42), Exe.Run);
    Exe.Free;
    Exe := nil;
    ImageBase := 0;
    Entry := NativeRtlLookupFunctionEntry(Address + 8, @ImageBase, nil);
    Assert.IsTrue(Entry = nil);
  finally
    Exe.Free;
    Pool.Free;
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.MultipleFunctionsLookup;
var
  Code: TBytes;
  P: TWin64UnwindPlan;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Base: UInt64;
  I: Integer;
begin
  SetLength(Code, 17);
  for I := 0 to High(Code) do Code[I] := $90;
  Code[0] := $C3;
  Code[16] := $C3;
  P := TWin64UnwindPlan.Create;
  try
    P.AddFunction(16).EndFunction(17).EndProlog(0);
    P.AddFunction(0).EndFunction(1).EndProlog(0);
    Exe := TExecutableCode.FromCodeWithUnwind(Code, P);
    try
      Base := UInt64(NativeUInt(Exe.EntryPoint));
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Base, @ImageBase, nil);
      Assert.IsTrue(Entry <> nil);
      Assert.AreEqual(Cardinal(0), Entry^.BeginAddress);
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Base + 16, @ImageBase, nil);
      Assert.IsTrue(Entry <> nil);
      Assert.AreEqual(Cardinal(16), Entry^.BeginAddress);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ExceptionUnwindsThroughBody;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Caught: Boolean;
begin
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    EmitStandardFrame(B, F, 32);
    B.Call(Pointer(@RaiseProbe)).Epilog.Ret;
    F.EndFunction(B.CodeSize);
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Caught := False;
      try
        Exe.Run;
      except
        on E: EUnwindProbe do Caught := E.Message = 'nativeasm-unwind-probe';
      end;
      Assert.IsTrue(Caught);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ExceptionUnwindsSavedNonVolatile;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Caught: Boolean;
begin
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    B.Sub(RSP, 40);
    F.AllocStack(B.CodeSize, 40);
    B.Mov(QWordPtr(ridRSP, 32), RBX);
    F.SaveNonVol(B.CodeSize, ridRBX, 32).EndProlog(B.CodeSize);
    B.Mov(RBX, Int64($1122334455667788));
    B.Call(Pointer(@RaiseProbe));
    B.Mov(RBX, QWordPtr(ridRSP, 32)).Add(RSP, 40).Ret;
    F.EndFunction(B.CodeSize);
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Caught := False;
      try
        Exe.Run;
      except
        on E: EUnwindProbe do Caught := E.Message = 'nativeasm-unwind-probe';
      end;
      Assert.IsTrue(Caught);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ExceptionUnwindsStackOnly;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Caught: Boolean;
begin
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    B.Sub(RSP, 40);
    F.AllocStack(B.CodeSize, 40).EndProlog(B.CodeSize);
    B.Call(Pointer(@RaiseProbe));
    B.Add(RSP, 40).Ret;
    F.EndFunction(B.CodeSize);
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Caught := False;
      try
        Exe.Run;
      except
        on E: EUnwindProbe do Caught := E.Message = 'nativeasm-unwind-probe';
      end;
      Assert.IsTrue(Caught);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ExceptionUnwindsFromPartialProlog;

  procedure RunTrap(Stage: Integer);
  var
    B: TAsmBuilder;
    P: TWin64UnwindPlan;
    F: TWin64UnwindFunction;
    Exe: TExecutableCode;
    Caught: Boolean;
  begin
    B := TAsmBuilder.New;
    P := TWin64UnwindPlan.Create;
    try
      F := P.AddFunction(0);
      B.Push(RBP);
      F.PushNonVol(B.CodeSize, ridRBP);
      if Stage = 0 then B.Ud2;
      B.Mov(RBP, RSP);
      F.SetFrame(B.CodeSize, ridRBP, 0);
      if Stage = 1 then B.Ud2;
      B.Sub(RSP, 32);
      F.AllocStack(B.CodeSize, 32);
      if Stage = 2 then B.Ud2;
      F.EndProlog(B.CodeSize);
      B.Epilog.Ret;
      F.EndFunction(B.CodeSize);
      Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
      try
        Caught := False;
        try
          Exe.Run;
        except
          on E: Exception do Caught := True;
        end;
        Assert.IsTrue(Caught);
      finally
        Exe.Free;
      end;
    finally
      P.Free;
      B.Free;
    end;
  end;

begin
  RunTrap(0);
  RunTrap(1);
  RunTrap(2);
end;

procedure TNativeAsmUnwindTests.ExceptionHandlerMetadataAndLookup;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Base: UInt64;
  U: PByte;
  HandlerRva: Cardinal;
  HandlerPtr: UInt64;
  D: TBytes;
begin
  ResetHandlerState;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    D := MakeHandlerData($A1, 6);
    F := P.AddFunction(0);
    EmitStandardFrame(B, F, 32);
    B.Mov(RAX, 42).Epilog.Ret;
    F.EndFunction(B.CodeSize).ExceptionHandler(Pointer(@ProbeExceptionHandler), D);
    D[0] := 0;
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Base := UInt64(NativeUInt(Exe.EntryPoint));
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Base + 8, @ImageBase, nil);
      Assert.IsTrue(Entry <> nil);
      Assert.AreEqual(Base, ImageBase);
      U := PByte(NativeUInt(Exe.EntryPoint) + Entry^.UnwindData);
      Assert.AreEqual(Byte(1), Byte(U^ and 7));
      Assert.AreEqual(Byte(1), Byte(U^ shr 3));
      HandlerRva := PCardinal(NativeUInt(U) + 12)^;
      Assert.IsTrue(HandlerRva > Entry^.UnwindData);
      Assert.AreEqual(Byte($A1), PByte(NativeUInt(U) + 16)^);
      Assert.AreEqual(Byte(1), PByte(NativeUInt(U) + 17)^);
      Assert.AreEqual(Byte(6), PByte(NativeUInt(U) + 22)^);
      U := PByte(NativeUInt(Exe.EntryPoint) + HandlerRva);
      Assert.AreEqual(Byte($48), PByte(NativeUInt(U) + 0)^);
      Assert.AreEqual(Byte($B8), PByte(NativeUInt(U) + 1)^);
      HandlerPtr := PUInt64(NativeUInt(U) + 2)^;
      Assert.AreEqual(UInt64(NativeUInt(@ProbeExceptionHandler)), HandlerPtr);
      Assert.AreEqual(Byte($FF), PByte(NativeUInt(U) + 10)^);
      Assert.AreEqual(Byte($E0), PByte(NativeUInt(U) + 11)^);
      Assert.AreEqual(UInt64(42), Exe.Run);
      Assert.AreEqual(0, GHandlerCalls);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ExceptionHandlerBodyDispatch;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Caught: Boolean;
begin
  ResetHandlerState;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    EmitStandardFrame(B, F, 32);
    B.Call(Pointer(@RaiseProbe)).Nop.Epilog.Ret;
    F.EndFunction(B.CodeSize).ExceptionHandler(Pointer(@ProbeExceptionHandler), MakeHandlerData($B1, 3));
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Caught := False;
      try
        Exe.Run;
      except
        on E: EUnwindProbe do Caught := E.Message = 'nativeasm-unwind-probe';
      end;
      Assert.IsTrue(Caught);
      Assert.AreEqual(1, GHandlerCalls);
      Assert.AreEqual(1, GHandlerTagCount);
      Assert.AreEqual(Byte($B1), GHandlerTags[0]);
      Assert.AreEqual(UInt64(NativeUInt(Exe.EntryPoint)), GHandlerImageBase);
      Assert.IsTrue((GHandlerControlPc >= GHandlerImageBase) and (GHandlerControlPc < GHandlerImageBase + UInt64(Exe.Size)));
      Assert.IsTrue(GHandlerEstablisherFrame <> 0);
      Assert.IsTrue(GHandlerData <> nil);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ExceptionHandlerContinueExecution;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
begin
  ResetHandlerState;
  GHandlerContinue := True;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    EmitStandardFrame(B, F, 32);
    B.Ud2.Mov(RAX, 42).Epilog.Ret;
    F.EndFunction(B.CodeSize).ExceptionHandler(Pointer(@ProbeExceptionHandler), MakeHandlerData($C1));
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Assert.AreEqual(UInt64(42), Exe.Run);
      Assert.AreEqual(1, GHandlerCalls);
      Assert.AreEqual(1, GHandlerTagCount);
      Assert.AreEqual(Byte($C1), GHandlerTags[0]);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
    GHandlerContinue := False;
  end;
end;

procedure TNativeAsmUnwindTests.ExceptionHandlerNestedFrames;
var
  InnerB, OuterB: TAsmBuilder;
  InnerP, OuterP: TWin64UnwindPlan;
  InnerF, OuterF: TWin64UnwindFunction;
  InnerExe, OuterExe: TExecutableCode;
  Caught: Boolean;
begin
  ResetHandlerState;
  InnerB := TAsmBuilder.New;
  OuterB := TAsmBuilder.New;
  InnerP := TWin64UnwindPlan.Create;
  OuterP := TWin64UnwindPlan.Create;
  InnerExe := nil;
  OuterExe := nil;
  try
    InnerF := InnerP.AddFunction(0);
    EmitStandardFrame(InnerB, InnerF, 32);
    InnerB.Call(Pointer(@RaiseProbe)).Nop.Epilog.Ret;
    InnerF.EndFunction(InnerB.CodeSize).ExceptionHandler(Pointer(@ProbeExceptionHandler), MakeHandlerData($D2));
    InnerExe := TExecutableCode.FromBuilderWithUnwind(InnerB, InnerP);

    OuterF := OuterP.AddFunction(0);
    EmitStandardFrame(OuterB, OuterF, 32);
    OuterB.Call(InnerExe.EntryPoint).Nop.Epilog.Ret;
    OuterF.EndFunction(OuterB.CodeSize).ExceptionHandler(Pointer(@ProbeExceptionHandler), MakeHandlerData($D1));
    OuterExe := TExecutableCode.FromBuilderWithUnwind(OuterB, OuterP);

    Caught := False;
    try
      OuterExe.Run;
    except
      on E: EUnwindProbe do Caught := E.Message = 'nativeasm-unwind-probe';
    end;
    Assert.IsTrue(Caught);
    Assert.AreEqual(2, GHandlerCalls);
    Assert.AreEqual(2, GHandlerTagCount);
    Assert.AreEqual(Byte($D2), GHandlerTags[0]);
    Assert.AreEqual(Byte($D1), GHandlerTags[1]);
  finally
    OuterExe.Free;
    InnerExe.Free;
    OuterP.Free;
    InnerP.Free;
    OuterB.Free;
    InnerB.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ExceptionHandlerNotCalledInProlog;
var
  Stage: Integer;
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Caught: Boolean;
begin
  for Stage := 0 to 2 do
  begin
    ResetHandlerState;
    B := TAsmBuilder.New;
    P := TWin64UnwindPlan.Create;
    try
      F := P.AddFunction(0);
      B.Push(RBP);
      F.PushNonVol(B.CodeSize, ridRBP);
      if Stage = 0 then B.Ud2;
      B.Mov(RBP, RSP);
      F.SetFrame(B.CodeSize, ridRBP, 0);
      if Stage = 1 then B.Ud2;
      B.Sub(RSP, 32);
      F.AllocStack(B.CodeSize, 32);
      if Stage = 2 then B.Ud2;
      F.EndProlog(B.CodeSize);
      B.Epilog.Ret;
      F.EndFunction(B.CodeSize).ExceptionHandler(Pointer(@ProbeExceptionHandler), MakeHandlerData($E1));
      Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
      try
        Caught := False;
        try
          Exe.Run;
        except
          on E: Exception do Caught := True;
        end;
        Assert.IsTrue(Caught);
        Assert.AreEqual(0, GHandlerCalls);
      finally
        Exe.Free;
      end;
    finally
      P.Free;
      B.Free;
    end;
  end;
end;

procedure TNativeAsmUnwindTests.ExceptionHandlerMultipleFunctions;
var
  Code: TBytes;
  P: TWin64UnwindPlan;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Base: UInt64;
  U: PByte;
  I: Integer;
begin
  ResetHandlerState;
  SetLength(Code, 17);
  for I := 0 to High(Code) do Code[I] := $90;
  Code[0] := $C3;
  Code[16] := $C3;
  P := TWin64UnwindPlan.Create;
  try
    P.AddFunction(16).EndFunction(17).EndProlog(0).ExceptionHandler(Pointer(@ProbeExceptionHandler), MakeHandlerData($F2));
    P.AddFunction(0).EndFunction(1).EndProlog(0).ExceptionHandler(Pointer(@ProbeExceptionHandler), MakeHandlerData($F1));
    Exe := TExecutableCode.FromCodeWithUnwind(Code, P);
    try
      Base := UInt64(NativeUInt(Exe.EntryPoint));
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Base, @ImageBase, nil);
      Assert.IsTrue(Entry <> nil);
      U := PByte(NativeUInt(Exe.EntryPoint) + Entry^.UnwindData);
      Assert.AreEqual(Byte($F1), PByte(NativeUInt(U) + 8)^);
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Base + 16, @ImageBase, nil);
      Assert.IsTrue(Entry <> nil);
      U := PByte(NativeUInt(Exe.EntryPoint) + Entry^.UnwindData);
      Assert.AreEqual(Byte($F2), PByte(NativeUInt(U) + 8)^);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ExceptionHandlerRegistrationStress;
var
  I: Integer;
  Code: TBytes;
  P: TWin64UnwindPlan;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Address: UInt64;
begin
  SetLength(Code, 1);
  Code[0] := $C3;
  P := TWin64UnwindPlan.Create;
  try
    P.AddFunction(0).EndFunction(1).EndProlog(0).ExceptionHandler(Pointer(@ProbeExceptionHandler), MakeHandlerData($91));
    for I := 1 to 128 do
    begin
      Exe := TExecutableCode.FromCodeWithUnwind(Code, P);
      Address := UInt64(NativeUInt(Exe.EntryPoint));
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Address, @ImageBase, nil);
      Assert.IsTrue(Entry <> nil);
      Exe.Free;
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Address, @ImageBase, nil);
      Assert.IsTrue(Entry = nil);
    end;
  finally
    P.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ExceptionHandlerAllocatorLifecycle;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Pool: TJitAllocator;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Address: UInt64;
  Caught: Boolean;
begin
  ResetHandlerState;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  Pool := TJitAllocator.Create;
  Exe := nil;
  try
    F := P.AddFunction(0);
    EmitStandardFrame(B, F, 32);
    B.Call(Pointer(@RaiseProbe)).Nop.Epilog.Ret;
    F.EndFunction(B.CodeSize).ExceptionHandler(Pointer(@ProbeExceptionHandler), MakeHandlerData($96));
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P, False, Pool);
    Address := UInt64(NativeUInt(Exe.EntryPoint));
    Caught := False;
    try
      Exe.Run;
    except
      on E: EUnwindProbe do Caught := True;
    end;
    Assert.IsTrue(Caught);
    Assert.AreEqual(1, GHandlerCalls);
    Assert.AreEqual(Byte($96), GHandlerTags[0]);
    Exe.Free;
    Exe := nil;
    ImageBase := 0;
    Entry := NativeRtlLookupFunctionEntry(Address, @ImageBase, nil);
    Assert.IsTrue(Entry = nil);
  finally
    Exe.Free;
    Pool.Free;
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ExceptionHandlerLargeFrame;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Caught: Boolean;
begin
  ResetHandlerState;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    B.Sub(RSP, 2056);
    F.AllocStack(B.CodeSize, 2056).EndProlog(B.CodeSize);
    B.Call(Pointer(@RaiseProbe)).Nop.Add(RSP, 2056).Ret;
    F.EndFunction(B.CodeSize).ExceptionHandler(Pointer(@ProbeExceptionHandler), MakeHandlerData($92));
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Caught := False;
      try
        Exe.Run;
      except
        on E: EUnwindProbe do Caught := True;
      end;
      Assert.IsTrue(Caught);
      Assert.AreEqual(1, GHandlerCalls);
      Assert.AreEqual(Byte($92), GHandlerTags[0]);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ExceptionHandlerSavedNonVolatile;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Caught: Boolean;
begin
  ResetHandlerState;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    B.Sub(RSP, 72);
    F.AllocStack(B.CodeSize, 72);
    B.Mov(QWordPtr(ridRSP, 32), RBX);
    F.SaveNonVol(B.CodeSize, ridRBX, 32);
    B.Movdqu(OWordPtr(ridRSP, 48), XMM6);
    F.SaveXmm128(B.CodeSize, 6, 48).EndProlog(B.CodeSize);
    B.Mov(RBX, Int64($1122334455667788));
    B.Call(Pointer(@RaiseProbe));
    B.Movdqu(XMM6, OWordPtr(ridRSP, 48));
    B.Mov(RBX, QWordPtr(ridRSP, 32)).Add(RSP, 72).Ret;
    F.EndFunction(B.CodeSize).ExceptionHandler(Pointer(@ProbeExceptionHandler), MakeHandlerData($93));
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Caught := False;
      try
        Exe.Run;
      except
        on E: EUnwindProbe do Caught := True;
      end;
      Assert.IsTrue(Caught);
      Assert.AreEqual(1, GHandlerCalls);
      Assert.AreEqual(Byte($93), GHandlerTags[0]);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ExceptionHandlerVirtualUnwindBodyAndEpilog;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Base, Establisher, HandlerAddress, ReturnAddress: UInt64;
  HandlerData, Handler: Pointer;
  Ctx: TContext;
  Raw: Pointer;
  BodyRsp: NativeUInt;
  BodyOffset, EpilogOffset: Integer;
  U: PByte;
begin
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    B.Sub(RSP, 40);
    F.AllocStack(B.CodeSize, 40).EndProlog(B.CodeSize);
    BodyOffset := B.CodeSize;
    B.Nop;
    EpilogOffset := B.CodeSize;
    B.Add(RSP, 40).Ret;
    F.EndFunction(B.CodeSize).ExceptionHandler(Pointer(@ProbeExceptionHandler), MakeHandlerData($94));
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Base := UInt64(NativeUInt(Exe.EntryPoint));
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Base + UInt64(BodyOffset), @ImageBase, nil);
      Assert.IsTrue(Entry <> nil);
      U := PByte(NativeUInt(Exe.EntryPoint) + Entry^.UnwindData);
      HandlerAddress := Base + PCardinal(NativeUInt(U) + 8)^;
      GetMem(Raw, 256);
      try
        BodyRsp := (NativeUInt(Raw) + 15) and not NativeUInt(15);
        ReturnAddress := $1122334455667788;
        PUInt64(BodyRsp + 40)^ := ReturnAddress;

        Ctx := Default(TContext);
        Ctx.Rsp := UInt64(BodyRsp);
        Ctx.Rip := Base + UInt64(BodyOffset);
        HandlerData := nil;
        Establisher := 0;
        Handler := NativeRtlVirtualUnwind(1, Base, Ctx.Rip, Entry, @Ctx, @HandlerData, @Establisher, nil);
        Assert.AreEqual(HandlerAddress, UInt64(NativeUInt(Handler)));
        Assert.IsTrue(HandlerData <> nil);
        Assert.AreEqual(Byte($94), PByte(HandlerData)^);
        Assert.AreEqual(ReturnAddress, Ctx.Rip);
        Assert.AreEqual(UInt64(BodyRsp + 48), Ctx.Rsp);

        PUInt64(BodyRsp + 40)^ := ReturnAddress;
        Ctx := Default(TContext);
        Ctx.Rsp := UInt64(BodyRsp);
        Ctx.Rip := Base + UInt64(EpilogOffset);
        HandlerData := nil;
        Establisher := 0;
        Handler := NativeRtlVirtualUnwind(1, Base, Ctx.Rip, Entry, @Ctx, @HandlerData, @Establisher, nil);
        Assert.IsTrue(Handler = nil);
        Assert.IsTrue(HandlerData = nil);
        Assert.AreEqual(ReturnAddress, Ctx.Rip);
        Assert.AreEqual(UInt64(BodyRsp + 48), Ctx.Rsp);
      finally
        FreeMem(Raw);
      end;
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ExceptionHandlerVirtualUnwindRestoresGpr;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Base, Establisher, ReturnAddress: UInt64;
  HandlerData, Handler: Pointer;
  Ctx: TContext;
  Raw: Pointer;
  BodyRsp: NativeUInt;
  BodyOffset: Integer;
begin
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    B.Sub(RSP, 40);
    F.AllocStack(B.CodeSize, 40);
    B.Mov(QWordPtr(ridRSP, 32), RBX);
    F.SaveNonVol(B.CodeSize, ridRBX, 32).EndProlog(B.CodeSize);
    BodyOffset := B.CodeSize;
    B.Nop.Mov(RBX, QWordPtr(ridRSP, 32)).Add(RSP, 40).Ret;
    F.EndFunction(B.CodeSize).ExceptionHandler(Pointer(@ProbeExceptionHandler), MakeHandlerData($95));
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Base := UInt64(NativeUInt(Exe.EntryPoint));
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Base + UInt64(BodyOffset), @ImageBase, nil);
      Assert.IsTrue(Entry <> nil);
      GetMem(Raw, 256);
      try
        BodyRsp := (NativeUInt(Raw) + 15) and not NativeUInt(15);
        PUInt64(BodyRsp + 32)^ := $4877665544332211;
        ReturnAddress := $123456789ABCDEF0;
        PUInt64(BodyRsp + 40)^ := ReturnAddress;
        Ctx := Default(TContext);
        Ctx.Rsp := UInt64(BodyRsp);
        Ctx.Rip := Base + UInt64(BodyOffset);
        Ctx.Rbx := $0102030405060708;
        HandlerData := nil;
        Establisher := 0;
        Handler := NativeRtlVirtualUnwind(1, Base, Ctx.Rip, Entry, @Ctx, @HandlerData, @Establisher, nil);
        Assert.IsTrue(Handler <> nil);
        Assert.IsTrue(HandlerData <> nil);
        Assert.AreEqual(Byte($95), PByte(HandlerData)^);
        Assert.AreEqual(UInt64($4877665544332211), Ctx.Rbx);
        Assert.AreEqual(ReturnAddress, Ctx.Rip);
        Assert.AreEqual(UInt64(BodyRsp + 48), Ctx.Rsp);
        Assert.AreEqual(UInt64(BodyRsp), Establisher);
      finally
        FreeMem(Raw);
      end;
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.UnwindHandlerMetadataAndLookup;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Base, HandlerPtr: UInt64;
  U: PByte;
  HandlerRva: Cardinal;
  D: TBytes;
begin
  ResetHandlerState;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    D := MakeHandlerData($A2, 6);
    F := P.AddFunction(0);
    EmitStandardFrame(B, F, 32);
    B.Mov(RAX, 42).Epilog.Ret;
    F.EndFunction(B.CodeSize).UnwindHandler(Pointer(@ProbeUnwindHandler), D);
    D[0] := 0;
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Base := UInt64(NativeUInt(Exe.EntryPoint));
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Base + 8, @ImageBase, nil);
      Assert.IsTrue(Entry <> nil);
      Assert.AreEqual(Base, ImageBase);
      U := PByte(NativeUInt(Exe.EntryPoint) + Entry^.UnwindData);
      Assert.AreEqual(Byte(1), Byte(U^ and 7));
      Assert.AreEqual(Byte(2), Byte(U^ shr 3));
      HandlerRva := PCardinal(NativeUInt(U) + 12)^;
      Assert.IsTrue(HandlerRva > Entry^.UnwindData);
      Assert.AreEqual(Byte($A2), PByte(NativeUInt(U) + 16)^);
      Assert.AreEqual(Byte(1), PByte(NativeUInt(U) + 17)^);
      Assert.AreEqual(Byte(6), PByte(NativeUInt(U) + 22)^);
      U := PByte(NativeUInt(Exe.EntryPoint) + HandlerRva);
      Assert.AreEqual(Byte($48), PByte(NativeUInt(U) + 0)^);
      Assert.AreEqual(Byte($B8), PByte(NativeUInt(U) + 1)^);
      HandlerPtr := PUInt64(NativeUInt(U) + 2)^;
      Assert.AreEqual(UInt64(NativeUInt(@ProbeUnwindHandler)), HandlerPtr);
      Assert.AreEqual(Byte($FF), PByte(NativeUInt(U) + 10)^);
      Assert.AreEqual(Byte($E0), PByte(NativeUInt(U) + 11)^);
      Assert.AreEqual(UInt64(42), Exe.Run);
      Assert.AreEqual(0, GUnwindHandlerCalls);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.UnwindHandlerBodyCleanup;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Caught: Boolean;
begin
  ResetHandlerState;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    EmitStandardFrame(B, F, 32);
    B.Call(Pointer(@RaiseProbe)).Nop.Epilog.Ret;
    F.EndFunction(B.CodeSize).UnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($B2, 3));
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Caught := False;
      try
        Exe.Run;
      except
        on E: EUnwindProbe do Caught := E.Message = 'nativeasm-unwind-probe';
      end;
      Assert.IsTrue(Caught);
      Assert.AreEqual(1, GUnwindHandlerCalls);
      Assert.AreEqual(0, GUnwindSearchCalls);
      Assert.AreEqual(1, GUnwindPassCalls);
      Assert.AreEqual(1, GUnwindTagCount);
      Assert.AreEqual(Byte($B2), GUnwindTags[0]);
      Assert.IsTrue((GUnwindFlags[0] and TestExceptionUnwindMask) <> 0);
      Assert.AreEqual(UInt64(NativeUInt(Exe.EntryPoint)), GUnwindImageBase);
      Assert.IsTrue((GUnwindControlPc >= GUnwindImageBase) and (GUnwindControlPc < GUnwindImageBase + UInt64(Exe.Size)));
      Assert.IsTrue(GUnwindEstablisherFrame <> 0);
      Assert.IsTrue(GUnwindHandlerData <> nil);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.UnwindHandlerNotCalledOnNormalReturn;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
begin
  ResetHandlerState;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    EmitStandardFrame(B, F, 32);
    B.Mov(RAX, 42).Epilog.Ret;
    F.EndFunction(B.CodeSize).UnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($C2));
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Assert.AreEqual(UInt64(42), Exe.Run);
      Assert.AreEqual(0, GUnwindHandlerCalls);
      Assert.AreEqual(0, GUnwindPassCalls);
      Assert.AreEqual(0, GUnwindSearchCalls);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.UnwindHandlerNestedFrames;
var
  InnerB, OuterB: TAsmBuilder;
  InnerP, OuterP: TWin64UnwindPlan;
  InnerF, OuterF: TWin64UnwindFunction;
  InnerExe, OuterExe: TExecutableCode;
  Caught: Boolean;
begin
  ResetHandlerState;
  InnerB := TAsmBuilder.New;
  OuterB := TAsmBuilder.New;
  InnerP := TWin64UnwindPlan.Create;
  OuterP := TWin64UnwindPlan.Create;
  InnerExe := nil;
  OuterExe := nil;
  try
    InnerF := InnerP.AddFunction(0);
    EmitStandardFrame(InnerB, InnerF, 32);
    InnerB.Call(Pointer(@RaiseProbe)).Nop.Epilog.Ret;
    InnerF.EndFunction(InnerB.CodeSize).UnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($D4));
    InnerExe := TExecutableCode.FromBuilderWithUnwind(InnerB, InnerP);

    OuterF := OuterP.AddFunction(0);
    EmitStandardFrame(OuterB, OuterF, 32);
    OuterB.Call(InnerExe.EntryPoint).Nop.Epilog.Ret;
    OuterF.EndFunction(OuterB.CodeSize).UnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($D3));
    OuterExe := TExecutableCode.FromBuilderWithUnwind(OuterB, OuterP);

    Caught := False;
    try
      OuterExe.Run;
    except
      on E: EUnwindProbe do Caught := E.Message = 'nativeasm-unwind-probe';
    end;
    Assert.IsTrue(Caught);
    Assert.AreEqual(2, GUnwindHandlerCalls);
    Assert.AreEqual(0, GUnwindSearchCalls);
    Assert.AreEqual(2, GUnwindPassCalls);
    Assert.AreEqual(2, GUnwindTagCount);
    Assert.AreEqual(Byte($D4), GUnwindTags[0]);
    Assert.AreEqual(Byte($D3), GUnwindTags[1]);
  finally
    OuterExe.Free;
    InnerExe.Free;
    OuterP.Free;
    InnerP.Free;
    OuterB.Free;
    InnerB.Free;
  end;
end;

procedure TNativeAsmUnwindTests.UnwindHandlerMultipleFunctions;
var
  Code: TBytes;
  P: TWin64UnwindPlan;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Base: UInt64;
  U: PByte;
  I: Integer;
begin
  ResetHandlerState;
  SetLength(Code, 33);
  for I := 0 to High(Code) do Code[I] := $90;
  Code[0] := $C3;
  Code[16] := $C3;
  Code[32] := $C3;
  P := TWin64UnwindPlan.Create;
  try
    P.AddFunction(32).EndFunction(33).EndProlog(0).UnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($E3));
    P.AddFunction(0).EndFunction(1).EndProlog(0).UnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($E1));
    P.AddFunction(16).EndFunction(17).EndProlog(0).UnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($E2));
    Exe := TExecutableCode.FromCodeWithUnwind(Code, P);
    try
      Base := UInt64(NativeUInt(Exe.EntryPoint));
      for I := 0 to 2 do
      begin
        ImageBase := 0;
        Entry := NativeRtlLookupFunctionEntry(Base + UInt64(I * 16), @ImageBase, nil);
        Assert.IsTrue(Entry <> nil);
        U := PByte(NativeUInt(Exe.EntryPoint) + Entry^.UnwindData);
        Assert.AreEqual(Byte(2), Byte(U^ shr 3));
        Assert.AreEqual(Byte($E1 + I), PByte(NativeUInt(U) + 8)^);
      end;
    finally
      Exe.Free;
    end;
  finally
    P.Free;
  end;
end;

procedure TNativeAsmUnwindTests.UnwindHandlerRegistrationStress;
var
  I: Integer;
  Code: TBytes;
  P: TWin64UnwindPlan;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Address: UInt64;
begin
  SetLength(Code, 1);
  Code[0] := $C3;
  P := TWin64UnwindPlan.Create;
  try
    P.AddFunction(0).EndFunction(1).EndProlog(0).UnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($E4));
    for I := 1 to 128 do
    begin
      Exe := TExecutableCode.FromCodeWithUnwind(Code, P);
      Address := UInt64(NativeUInt(Exe.EntryPoint));
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Address, @ImageBase, nil);
      Assert.IsTrue(Entry <> nil);
      Exe.Free;
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Address, @ImageBase, nil);
      Assert.IsTrue(Entry = nil);
    end;
  finally
    P.Free;
  end;
end;

procedure TNativeAsmUnwindTests.UnwindHandlerDispatchStress;
var
  I: Integer;
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Caught: Boolean;
begin
  ResetHandlerState;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    EmitStandardFrame(B, F, 32);
    B.Call(Pointer(@RaiseProbe)).Nop.Epilog.Ret;
    F.EndFunction(B.CodeSize).UnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($EB));
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      for I := 1 to 64 do
      begin
        Caught := False;
        try
          Exe.Run;
        except
          on E: EUnwindProbe do Caught := True;
        end;
        Assert.IsTrue(Caught);
      end;
      Assert.AreEqual(64, GUnwindHandlerCalls);
      Assert.AreEqual(0, GUnwindSearchCalls);
      Assert.AreEqual(64, GUnwindPassCalls);
      Assert.AreEqual(64, GUnwindTagCount);
      for I := 0 to 63 do Assert.AreEqual(Byte($EB), GUnwindTags[I]);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.UnwindHandlerAllocatorLifecycle;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Pool: TJitAllocator;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Address: UInt64;
  Caught: Boolean;
begin
  ResetHandlerState;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  Pool := TJitAllocator.Create;
  Exe := nil;
  try
    F := P.AddFunction(0);
    EmitStandardFrame(B, F, 32);
    B.Call(Pointer(@RaiseProbe)).Nop.Epilog.Ret;
    F.EndFunction(B.CodeSize).UnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($E5));
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P, False, Pool);
    Address := UInt64(NativeUInt(Exe.EntryPoint));
    Caught := False;
    try
      Exe.Run;
    except
      on E: EUnwindProbe do Caught := True;
    end;
    Assert.IsTrue(Caught);
    Assert.AreEqual(1, GUnwindHandlerCalls);
    Assert.AreEqual(1, GUnwindPassCalls);
    Assert.AreEqual(Byte($E5), GUnwindTags[0]);
    Exe.Free;
    Exe := nil;
    ImageBase := 0;
    Entry := NativeRtlLookupFunctionEntry(Address, @ImageBase, nil);
    Assert.IsTrue(Entry = nil);
  finally
    Exe.Free;
    Pool.Free;
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.UnwindHandlerLargeFrame;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Caught: Boolean;
begin
  ResetHandlerState;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    B.Sub(RSP, 2056);
    F.AllocStack(B.CodeSize, 2056).EndProlog(B.CodeSize);
    B.Call(Pointer(@RaiseProbe)).Nop.Add(RSP, 2056).Ret;
    F.EndFunction(B.CodeSize).UnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($E6));
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Caught := False;
      try
        Exe.Run;
      except
        on E: EUnwindProbe do Caught := True;
      end;
      Assert.IsTrue(Caught);
      Assert.AreEqual(1, GUnwindHandlerCalls);
      Assert.AreEqual(1, GUnwindPassCalls);
      Assert.AreEqual(Byte($E6), GUnwindTags[0]);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.UnwindHandlerSavedNonVolatile;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Caught: Boolean;
begin
  ResetHandlerState;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    B.Sub(RSP, 72);
    F.AllocStack(B.CodeSize, 72);
    B.Mov(QWordPtr(ridRSP, 32), RBX);
    F.SaveNonVol(B.CodeSize, ridRBX, 32);
    B.Movdqu(OWordPtr(ridRSP, 48), XMM6);
    F.SaveXmm128(B.CodeSize, 6, 48).EndProlog(B.CodeSize);
    B.Mov(RBX, Int64($1122334455667788));
    B.Call(Pointer(@RaiseProbe));
    B.Movdqu(XMM6, OWordPtr(ridRSP, 48));
    B.Mov(RBX, QWordPtr(ridRSP, 32)).Add(RSP, 72).Ret;
    F.EndFunction(B.CodeSize).UnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($E7));
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Caught := False;
      try
        Exe.Run;
      except
        on E: EUnwindProbe do Caught := True;
      end;
      Assert.IsTrue(Caught);
      Assert.AreEqual(1, GUnwindHandlerCalls);
      Assert.AreEqual(1, GUnwindPassCalls);
      Assert.AreEqual(Byte($E7), GUnwindTags[0]);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.UnwindHandlerVirtualUnwindSelection;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Base, Establisher, HandlerAddress, ReturnAddress: UInt64;
  HandlerData, Handler: Pointer;
  Ctx: TContext;
  Raw: Pointer;
  BodyRsp: NativeUInt;
  BodyOffset: Integer;
  U: PByte;
begin
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    B.Sub(RSP, 40);
    F.AllocStack(B.CodeSize, 40).EndProlog(B.CodeSize);
    BodyOffset := B.CodeSize;
    B.Nop.Add(RSP, 40).Ret;
    F.EndFunction(B.CodeSize).UnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($E8));
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Base := UInt64(NativeUInt(Exe.EntryPoint));
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Base + UInt64(BodyOffset), @ImageBase, nil);
      Assert.IsTrue(Entry <> nil);
      U := PByte(NativeUInt(Exe.EntryPoint) + Entry^.UnwindData);
      HandlerAddress := Base + PCardinal(NativeUInt(U) + 8)^;
      GetMem(Raw, 256);
      try
        BodyRsp := (NativeUInt(Raw) + 15) and not NativeUInt(15);
        ReturnAddress := $1020304050607080;
        PUInt64(BodyRsp + 40)^ := ReturnAddress;

        Ctx := Default(TContext);
        Ctx.Rsp := UInt64(BodyRsp);
        Ctx.Rip := Base + UInt64(BodyOffset);
        HandlerData := nil;
        Establisher := 0;
        Handler := NativeRtlVirtualUnwind(2, Base, Ctx.Rip, Entry, @Ctx, @HandlerData, @Establisher, nil);
        Assert.AreEqual(HandlerAddress, UInt64(NativeUInt(Handler)));
        Assert.IsTrue(HandlerData <> nil);
        Assert.AreEqual(Byte($E8), PByte(HandlerData)^);
        Assert.AreEqual(ReturnAddress, Ctx.Rip);
        Assert.AreEqual(UInt64(BodyRsp + 48), Ctx.Rsp);

        PUInt64(BodyRsp + 40)^ := ReturnAddress;
        Ctx := Default(TContext);
        Ctx.Rsp := UInt64(BodyRsp);
        Ctx.Rip := Base + UInt64(BodyOffset);
        HandlerData := nil;
        Establisher := 0;
        Handler := NativeRtlVirtualUnwind(1, Base, Ctx.Rip, Entry, @Ctx, @HandlerData, @Establisher, nil);
        Assert.IsTrue(Handler = nil);
        Assert.IsTrue(HandlerData = nil);
        Assert.AreEqual(ReturnAddress, Ctx.Rip);
        Assert.AreEqual(UInt64(BodyRsp + 48), Ctx.Rsp);
      finally
        FreeMem(Raw);
      end;
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ExceptionAndUnwindHandlerTwoPass;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Caught: Boolean;
begin
  ResetHandlerState;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    EmitStandardFrame(B, F, 32);
    B.Call(Pointer(@RaiseProbe)).Nop.Epilog.Ret;
    F.EndFunction(B.CodeSize).ExceptionAndUnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($E9));
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Caught := False;
      try
        Exe.Run;
      except
        on E: EUnwindProbe do Caught := True;
      end;
      Assert.IsTrue(Caught);
      Assert.AreEqual(2, GUnwindHandlerCalls);
      Assert.AreEqual(1, GUnwindSearchCalls);
      Assert.AreEqual(1, GUnwindPassCalls);
      Assert.AreEqual(2, GUnwindTagCount);
      Assert.AreEqual(Byte($E9), GUnwindTags[0]);
      Assert.AreEqual(Byte($E9), GUnwindTags[1]);
      Assert.IsTrue((GUnwindFlags[0] and TestExceptionUnwindMask) = 0);
      Assert.IsTrue((GUnwindFlags[1] and TestExceptionUnwindMask) <> 0);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ExceptionAndUnwindHandlerVirtualUnwindSelection;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Base, Establisher, HandlerAddress, ReturnAddress: UInt64;
  HandlerData, Handler: Pointer;
  Ctx: TContext;
  Raw: Pointer;
  BodyRsp: NativeUInt;
  BodyOffset: Integer;
  U: PByte;
begin
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    B.Sub(RSP, 40);
    F.AllocStack(B.CodeSize, 40).EndProlog(B.CodeSize);
    BodyOffset := B.CodeSize;
    B.Nop.Add(RSP, 40).Ret;
    F.EndFunction(B.CodeSize).ExceptionAndUnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($EA));
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Base := UInt64(NativeUInt(Exe.EntryPoint));
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Base + UInt64(BodyOffset), @ImageBase, nil);
      Assert.IsTrue(Entry <> nil);
      U := PByte(NativeUInt(Exe.EntryPoint) + Entry^.UnwindData);
      Assert.AreEqual(Byte(3), Byte(U^ shr 3));
      HandlerAddress := Base + PCardinal(NativeUInt(U) + 8)^;
      GetMem(Raw, 256);
      try
        BodyRsp := (NativeUInt(Raw) + 15) and not NativeUInt(15);
        ReturnAddress := $8877665544332211;
        PUInt64(BodyRsp + 40)^ := ReturnAddress;
        Ctx := Default(TContext);
        Ctx.Rsp := UInt64(BodyRsp);
        Ctx.Rip := Base + UInt64(BodyOffset);
        HandlerData := nil;
        Establisher := 0;
        Handler := NativeRtlVirtualUnwind(1, Base, Ctx.Rip, Entry, @Ctx, @HandlerData, @Establisher, nil);
        Assert.AreEqual(HandlerAddress, UInt64(NativeUInt(Handler)));
        Assert.AreEqual(Byte($EA), PByte(HandlerData)^);

        PUInt64(BodyRsp + 40)^ := ReturnAddress;
        Ctx := Default(TContext);
        Ctx.Rsp := UInt64(BodyRsp);
        Ctx.Rip := Base + UInt64(BodyOffset);
        HandlerData := nil;
        Establisher := 0;
        Handler := NativeRtlVirtualUnwind(2, Base, Ctx.Rip, Entry, @Ctx, @HandlerData, @Establisher, nil);
        Assert.AreEqual(HandlerAddress, UInt64(NativeUInt(Handler)));
        Assert.AreEqual(Byte($EA), PByte(HandlerData)^);
      finally
        FreeMem(Raw);
      end;
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;
procedure TNativeAsmUnwindTests.ChainInfoMetadataMatchesClang;
var
  P: TWin64UnwindPlan;
  Root, Child: TWin64UnwindFunction;
  M: TBytes;
  R: TWin64RuntimeFunctionArray;
begin
  P := TWin64UnwindPlan.Create;
  try
    Root := P.AddFunction(0).EndFunction(16);
    Root.PushNonVol(1, ridRBP).SetFrame(4, ridRBP, 0).AllocStack(8, 32).EndProlog(8);
    Child := P.AddFunction(9).EndFunction(10).EndProlog(0).ChainTo(Root);
    P.Build(16, 16, M, R);
    Assert.AreEqual('01080305083204030150000021000000000000001000000010000000', BytesHex(M));
    Assert.AreEqual(NativeInt(2), Length(R));
    Assert.AreEqual(Cardinal(0), R[0].BeginAddress);
    Assert.AreEqual(Cardinal(16), R[0].EndAddress);
    Assert.AreEqual(Cardinal(16), R[0].UnwindData);
    Assert.AreEqual(Cardinal(9), R[1].BeginAddress);
    Assert.AreEqual(Cardinal(10), R[1].EndAddress);
    Assert.AreEqual(Cardinal(28), R[1].UnwindData);
  finally
    P.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ChainInfoRuntimeLookupAndRemoval;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  Root, Child: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Base: UInt64;
  ChildBegin, ChildEnd: Integer;
  U: PByte;
begin
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    Root := P.AddFunction(0);
    EmitStandardFrame(B, Root, 32);
    ChildBegin := B.CodeSize;
    B.Nop(2);
    ChildEnd := B.CodeSize;
    B.Epilog.Ret;
    Root.EndFunction(B.CodeSize);
    Child := P.AddFunction(Cardinal(ChildBegin)).EndFunction(Cardinal(ChildEnd)).EndProlog(0).ChainTo(Root);
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Base := UInt64(NativeUInt(Exe.EntryPoint));
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Base + UInt64(ChildBegin), @ImageBase, nil);
      Assert.IsTrue(Entry <> nil);
      Assert.AreEqual(Cardinal(ChildBegin), Entry^.BeginAddress);
      Assert.AreEqual(Cardinal(ChildEnd), Entry^.EndAddress);
      U := PByte(NativeUInt(Exe.EntryPoint) + Entry^.UnwindData);
      Assert.AreEqual(Byte(4), Byte(U^ shr 3));
      Assert.AreEqual(Cardinal(0), PCardinal(NativeUInt(U) + 4)^);
      Assert.AreEqual(Cardinal(B.CodeSize), PCardinal(NativeUInt(U) + 8)^);
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Base + 1, @ImageBase, nil);
      Assert.IsTrue(Entry <> nil);
      Assert.AreEqual(Cardinal(0), Entry^.BeginAddress);
    finally
      Exe.Free;
    end;
    ImageBase := 0;
    Entry := NativeRtlLookupFunctionEntry(Base + UInt64(ChildBegin), @ImageBase, nil);
    Assert.IsTrue(Entry = nil);
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ChainInfoNonContiguousLookup;
var
  Code: TBytes;
  P: TWin64UnwindPlan;
  Root, Child: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Base: UInt64;
begin
  SetLength(Code, 17);
  FillChar(Code[0], Length(Code), $90);
  Code[0] := $C3;
  Code[16] := $C3;
  P := TWin64UnwindPlan.Create;
  try
    Root := P.AddFunction(0).EndFunction(1).EndProlog(0);
    Child := P.AddFunction(16).EndFunction(17).EndProlog(0).ChainTo(Root);
    Exe := TExecutableCode.FromCodeWithUnwind(Code, P);
    try
      Base := UInt64(NativeUInt(Exe.EntryPoint));
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Base + 16, @ImageBase, nil);
      Assert.IsTrue(Entry <> nil);
      Assert.AreEqual(Cardinal(16), Entry^.BeginAddress);
      Assert.AreEqual(Cardinal(17), Entry^.EndAddress);
      Assert.AreEqual(Base, ImageBase);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ChainInfoInheritedExceptionHandler;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  Root, Child: TWin64UnwindFunction;
  Exe: TExecutableCode;
  ChildBegin, ChildEnd: Integer;
  Caught: Boolean;
begin
  ResetHandlerState;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    Root := P.AddFunction(0);
    B.Sub(RSP, 40);
    Root.AllocStack(B.CodeSize, 40).EndProlog(B.CodeSize);
    ChildBegin := B.CodeSize;
    B.Call(Pointer(@RaiseProbe)).Nop;
    ChildEnd := B.CodeSize;
    B.Add(RSP, 40).Ret;
    Root.EndFunction(B.CodeSize).ExceptionHandler(Pointer(@ProbeExceptionHandler), MakeHandlerData($F1));
    Child := P.AddFunction(Cardinal(ChildBegin)).EndFunction(Cardinal(ChildEnd)).EndProlog(0).ChainTo(Root);
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Caught := False;
      try
        Exe.Run;
      except
        on E: EUnwindProbe do Caught := True;
      end;
      Assert.IsTrue(Caught);
      Assert.AreEqual(1, GHandlerCalls);
      Assert.AreEqual(1, GHandlerTagCount);
      Assert.AreEqual(Byte($F1), GHandlerTags[0]);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ChainInfoInheritedUnwindHandler;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  Root, Child: TWin64UnwindFunction;
  Exe: TExecutableCode;
  ChildBegin, ChildEnd: Integer;
  Caught: Boolean;
begin
  ResetHandlerState;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    Root := P.AddFunction(0);
    B.Sub(RSP, 40);
    Root.AllocStack(B.CodeSize, 40).EndProlog(B.CodeSize);
    ChildBegin := B.CodeSize;
    B.Call(Pointer(@RaiseProbe)).Nop;
    ChildEnd := B.CodeSize;
    B.Add(RSP, 40).Ret;
    Root.EndFunction(B.CodeSize).UnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($F2));
    Child := P.AddFunction(Cardinal(ChildBegin)).EndFunction(Cardinal(ChildEnd)).EndProlog(0).ChainTo(Root);
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Caught := False;
      try
        Exe.Run;
      except
        on E: EUnwindProbe do Caught := True;
      end;
      Assert.IsTrue(Caught);
      Assert.AreEqual(1, GUnwindHandlerCalls);
      Assert.AreEqual(0, GUnwindSearchCalls);
      Assert.AreEqual(1, GUnwindPassCalls);
      Assert.AreEqual(Byte($F2), GUnwindTags[0]);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ChainInfoInheritedCombinedHandler;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  Root, Child: TWin64UnwindFunction;
  Exe: TExecutableCode;
  ChildBegin, ChildEnd: Integer;
  Caught: Boolean;
begin
  ResetHandlerState;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    Root := P.AddFunction(0);
    B.Sub(RSP, 40);
    Root.AllocStack(B.CodeSize, 40).EndProlog(B.CodeSize);
    ChildBegin := B.CodeSize;
    B.Call(Pointer(@RaiseProbe)).Nop;
    ChildEnd := B.CodeSize;
    B.Add(RSP, 40).Ret;
    Root.EndFunction(B.CodeSize).ExceptionAndUnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($F3));
    Child := P.AddFunction(Cardinal(ChildBegin)).EndFunction(Cardinal(ChildEnd)).EndProlog(0).ChainTo(Root);
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Caught := False;
      try
        Exe.Run;
      except
        on E: EUnwindProbe do Caught := True;
      end;
      Assert.IsTrue(Caught);
      Assert.AreEqual(2, GUnwindHandlerCalls);
      Assert.AreEqual(1, GUnwindSearchCalls);
      Assert.AreEqual(1, GUnwindPassCalls);
      Assert.AreEqual(2, GUnwindTagCount);
      Assert.AreEqual(Byte($F3), GUnwindTags[0]);
      Assert.AreEqual(Byte($F3), GUnwindTags[1]);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ChainInfoNestedLevelsExceptionHandler;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  Root, Child1, Child2: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Child1Begin, Child1End, Child2Begin, Child2End: Integer;
  Caught: Boolean;
begin
  ResetHandlerState;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    Root := P.AddFunction(0);
    B.Sub(RSP, 40);
    Root.AllocStack(B.CodeSize, 40).EndProlog(B.CodeSize);
    Child1Begin := B.CodeSize;
    B.Nop;
    Child2Begin := B.CodeSize;
    B.Call(Pointer(@RaiseProbe)).Nop;
    Child2End := B.CodeSize;
    B.Nop;
    Child1End := B.CodeSize;
    B.Add(RSP, 40).Ret;
    Root.EndFunction(B.CodeSize).ExceptionHandler(Pointer(@ProbeExceptionHandler), MakeHandlerData($F4));
    Child1 := P.AddFunction(Cardinal(Child1Begin)).EndFunction(Cardinal(Child1End)).EndProlog(0).ChainTo(Root);
    Child2 := P.AddFunction(Cardinal(Child2Begin)).EndFunction(Cardinal(Child2End)).EndProlog(0).ChainTo(Child1);
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Caught := False;
      try
        Exe.Run;
      except
        on E: EUnwindProbe do Caught := True;
      end;
      Assert.IsTrue(Caught);
      Assert.AreEqual(1, GHandlerCalls);
      Assert.AreEqual(Byte($F4), GHandlerTags[0]);
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ChainInfoGroupedSaveNonVolVirtualUnwind;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  Root, Child: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Base, Establisher, ReturnAddress, SavedRbx: UInt64;
  HandlerData, Handler: Pointer;
  Ctx: TContext;
  Raw: Pointer;
  BodyRsp: NativeUInt;
  ChildBegin, ChildEnd, BodyOffset: Integer;
begin
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    Root := P.AddFunction(0);
    B.Sub(RSP, 40);
    Root.AllocStack(B.CodeSize, 40).EndProlog(B.CodeSize);
    ChildBegin := B.CodeSize;
    B.Mov(QWordPtr(ridRSP, 16), RBX);
    Child := P.AddFunction(Cardinal(ChildBegin));
    Child.SaveNonVol(B.CodeSize - ChildBegin, ridRBX, 16).EndProlog(B.CodeSize - ChildBegin);
    BodyOffset := B.CodeSize;
    B.Nop;
    ChildEnd := B.CodeSize;
    B.Mov(RBX, QWordPtr(ridRSP, 16)).Add(RSP, 40).Ret;
    Root.EndFunction(B.CodeSize);
    Child.EndFunction(Cardinal(ChildEnd)).ChainTo(Root);
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Base := UInt64(NativeUInt(Exe.EntryPoint));
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Base + UInt64(BodyOffset), @ImageBase, nil);
      Assert.IsTrue(Entry <> nil);
      Assert.AreEqual(Cardinal(ChildBegin), Entry^.BeginAddress);
      GetMem(Raw, 256);
      try
        BodyRsp := (NativeUInt(Raw) + 15) and not NativeUInt(15);
        SavedRbx := $1122334455667788;
        ReturnAddress := $8877665544332211;
        PUInt64(BodyRsp + 16)^ := SavedRbx;
        PUInt64(BodyRsp + 40)^ := ReturnAddress;
        Ctx := Default(TContext);
        Ctx.Rsp := UInt64(BodyRsp);
        Ctx.Rip := Base + UInt64(BodyOffset);
        Ctx.Rbx := $0102030405060708;
        HandlerData := nil;
        Establisher := 0;
        Handler := NativeRtlVirtualUnwind(1, Base, Ctx.Rip, Entry, @Ctx, @HandlerData, @Establisher, nil);
        Assert.IsTrue(Handler = nil);
        Assert.IsTrue(HandlerData = nil);
        Assert.AreEqual(SavedRbx, Ctx.Rbx);
        Assert.AreEqual(ReturnAddress, Ctx.Rip);
        Assert.AreEqual(UInt64(BodyRsp + 48), Ctx.Rsp);
      finally
        FreeMem(Raw);
      end;
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ChainInfoFramePointerVirtualUnwind;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  Root, Child: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Base, Establisher, ReturnAddress, SavedRbp: UInt64;
  HandlerData, Handler: Pointer;
  Ctx: TContext;
  Raw: Pointer;
  BodyRsp: NativeUInt;
  ChildBegin, ChildEnd: Integer;
begin
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    Root := P.AddFunction(0);
    EmitStandardFrame(B, Root, 32);
    ChildBegin := B.CodeSize;
    B.Nop(2);
    ChildEnd := B.CodeSize;
    B.Epilog.Ret;
    Root.EndFunction(B.CodeSize);
    Child := P.AddFunction(Cardinal(ChildBegin)).EndFunction(Cardinal(ChildEnd)).EndProlog(0).ChainTo(Root);
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Base := UInt64(NativeUInt(Exe.EntryPoint));
      ImageBase := 0;
      Entry := NativeRtlLookupFunctionEntry(Base + UInt64(ChildBegin), @ImageBase, nil);
      Assert.IsTrue(Entry <> nil);
      GetMem(Raw, 256);
      try
        BodyRsp := (NativeUInt(Raw) + 15) and not NativeUInt(15);
        SavedRbp := $1020304050607080;
        ReturnAddress := $8070605040302010;
        PUInt64(BodyRsp + 32)^ := SavedRbp;
        PUInt64(BodyRsp + 40)^ := ReturnAddress;
        Ctx := Default(TContext);
        Ctx.Rsp := UInt64(BodyRsp);
        Ctx.Rbp := UInt64(BodyRsp + 32);
        Ctx.Rip := Base + UInt64(ChildBegin);
        HandlerData := nil;
        Establisher := 0;
        Handler := NativeRtlVirtualUnwind(1, Base, Ctx.Rip, Entry, @Ctx, @HandlerData, @Establisher, nil);
        Assert.IsTrue(Handler = nil);
        Assert.AreEqual(SavedRbp, Ctx.Rbp);
        Assert.AreEqual(ReturnAddress, Ctx.Rip);
        Assert.AreEqual(UInt64(BodyRsp + 48), Ctx.Rsp);
      finally
        FreeMem(Raw);
      end;
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;


procedure TNativeAsmUnwindTests.ChainInfoVirtualUnwindInheritedHandler;
var
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  Root, Child: TWin64UnwindFunction;
  Exe: TExecutableCode;
  RootEntry, ChildEntry: PWin64RuntimeFunction;
  ImageBase, Base, Establisher, HandlerAddress, ReturnAddress: UInt64;
  HandlerData, Handler: Pointer;
  Ctx: TContext;
  Raw: Pointer;
  BodyRsp: NativeUInt;
  ChildBegin, ChildEnd: Integer;
  U: PByte;
begin
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    Root := P.AddFunction(0);
    B.Sub(RSP, 40);
    Root.AllocStack(B.CodeSize, 40).EndProlog(B.CodeSize);
    ChildBegin := B.CodeSize;
    B.Nop(2);
    ChildEnd := B.CodeSize;
    B.Add(RSP, 40).Ret;
    Root.EndFunction(B.CodeSize).ExceptionHandler(Pointer(@ProbeExceptionHandler), MakeHandlerData($F5));
    Child := P.AddFunction(Cardinal(ChildBegin)).EndFunction(Cardinal(ChildEnd)).EndProlog(0).ChainTo(Root);
    Exe := TExecutableCode.FromBuilderWithUnwind(B, P);
    try
      Base := UInt64(NativeUInt(Exe.EntryPoint));
      ImageBase := 0;
      RootEntry := NativeRtlLookupFunctionEntry(Base + 1, @ImageBase, nil);
      Assert.IsTrue(RootEntry <> nil);
      U := PByte(NativeUInt(Exe.EntryPoint) + RootEntry^.UnwindData);
      HandlerAddress := Base + PCardinal(NativeUInt(U) + 8)^;
      ImageBase := 0;
      ChildEntry := NativeRtlLookupFunctionEntry(Base + UInt64(ChildBegin), @ImageBase, nil);
      Assert.IsTrue(ChildEntry <> nil);
      GetMem(Raw, 256);
      try
        BodyRsp := (NativeUInt(Raw) + 15) and not NativeUInt(15);
        ReturnAddress := $ABCDEF0123456789;
        PUInt64(BodyRsp + 40)^ := ReturnAddress;
        Ctx := Default(TContext);
        Ctx.Rsp := UInt64(BodyRsp);
        Ctx.Rip := Base + UInt64(ChildBegin);
        HandlerData := nil;
        Establisher := 0;
        Handler := NativeRtlVirtualUnwind(1, Base, Ctx.Rip, ChildEntry, @Ctx, @HandlerData, @Establisher, nil);
        Assert.AreEqual(HandlerAddress, UInt64(NativeUInt(Handler)));
        Assert.IsTrue(HandlerData <> nil);
        Assert.AreEqual(Byte($F5), PByte(HandlerData)^);
        Assert.AreEqual(ReturnAddress, Ctx.Rip);
        Assert.AreEqual(UInt64(BodyRsp + 48), Ctx.Rsp);
      finally
        FreeMem(Raw);
      end;
    finally
      Exe.Free;
    end;
  finally
    P.Free;
    B.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ChainInfoRegistrationStress;
const
  ChildCount = 64;
var
  Code: TBytes;
  P: TWin64UnwindPlan;
  Root, Child: TWin64UnwindFunction;
  Exe: TExecutableCode;
  Entry: PWin64RuntimeFunction;
  ImageBase, Base: UInt64;
  I, BeginOffset: Integer;
begin
  SetLength(Code, ChildCount * 4 + 16);
  FillChar(Code[0], Length(Code), $90);
  Code[High(Code)] := $C3;
  P := TWin64UnwindPlan.Create;
  try
    Root := P.AddFunction(0).EndFunction(Cardinal(Length(Code))).EndProlog(0);
    for I := 0 to ChildCount - 1 do
    begin
      BeginOffset := 8 + I * 4;
      Child := P.AddFunction(Cardinal(BeginOffset)).EndFunction(Cardinal(BeginOffset + 1)).EndProlog(0).ChainTo(Root);
    end;
    Exe := TExecutableCode.FromCodeWithUnwind(Code, P);
    try
      Base := UInt64(NativeUInt(Exe.EntryPoint));
      for I := 0 to ChildCount - 1 do
      begin
        BeginOffset := 8 + I * 4;
        ImageBase := 0;
        Entry := NativeRtlLookupFunctionEntry(Base + UInt64(BeginOffset), @ImageBase, nil);
        Assert.IsTrue(Entry <> nil);
        Assert.AreEqual(Cardinal(BeginOffset), Entry^.BeginAddress);
      end;
    finally
      Exe.Free;
    end;
  finally
    P.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ChainInfoRejectsLanguageHandler;
var
  P: TWin64UnwindPlan;
  Root, Child: TWin64UnwindFunction;
begin
  P := TWin64UnwindPlan.Create;
  try
    Root := P.AddFunction(0).EndFunction(20).EndProlog(0);
    Child := P.AddFunction(10).EndFunction(11).EndProlog(0).ChainTo(Root);
    ExpectError('handler on chained info', procedure begin Child.ExceptionHandler(Pointer(@ProbeExceptionHandler), nil); end);
    ExpectError('duplicate chain target', procedure begin Child.ChainTo(Root); end);
  finally
    P.Free;
  end;

  P := TWin64UnwindPlan.Create;
  try
    Root := P.AddFunction(0).EndFunction(20).EndProlog(0);
    Child := P.AddFunction(10).EndFunction(11).EndProlog(0).ExceptionHandler(Pointer(@ProbeExceptionHandler), nil);
    ExpectError('chain after handler', procedure begin Child.ChainTo(Root); end);
    ExpectError('nil chain target', procedure begin Root.ChainTo(nil); end);
    ExpectError('self chain target', procedure begin Root.ChainTo(Root); end);
  finally
    P.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ChainInfoRejectsUnsupportedOperations;
var
  P: TWin64UnwindPlan;
  Root, Child: TWin64UnwindFunction;
  M: TBytes;
  R: TWin64RuntimeFunctionArray;

  procedure CheckPush;
  begin
    P := TWin64UnwindPlan.Create;
    try
      Root := P.AddFunction(0).EndFunction(40).EndProlog(0);
      Child := P.AddFunction(10).EndFunction(20);
      Child.PushNonVol(1, ridRBX).EndProlog(1).ChainTo(Root);
      ExpectError('chained push', procedure begin P.Build(40, 40, M, R); end);
    finally
      P.Free;
    end;
  end;

  procedure CheckAlloc;
  begin
    P := TWin64UnwindPlan.Create;
    try
      Root := P.AddFunction(0).EndFunction(40).EndProlog(0);
      Child := P.AddFunction(10).EndFunction(20);
      Child.AllocStack(1, 32).EndProlog(1).ChainTo(Root);
      ExpectError('chained alloc', procedure begin P.Build(40, 40, M, R); end);
    finally
      P.Free;
    end;
  end;

  procedure CheckFrame;
  begin
    P := TWin64UnwindPlan.Create;
    try
      Root := P.AddFunction(0).EndFunction(40).EndProlog(0);
      Child := P.AddFunction(10).EndFunction(20);
      Child.SetFrame(1, ridRBP, 0).EndProlog(1).ChainTo(Root);
      ExpectError('chained frame', procedure begin P.Build(40, 40, M, R); end);
    finally
      P.Free;
    end;
  end;

  procedure CheckXmm;
  begin
    P := TWin64UnwindPlan.Create;
    try
      Root := P.AddFunction(0).EndFunction(40).EndProlog(0);
      Child := P.AddFunction(10).EndFunction(20);
      Child.SaveXmm128(1, 6, 16).EndProlog(1).ChainTo(Root);
      ExpectError('chained xmm save', procedure begin P.Build(40, 40, M, R); end);
    finally
      P.Free;
    end;
  end;

begin
  CheckPush;
  CheckAlloc;
  CheckFrame;
  CheckXmm;
end;

procedure TNativeAsmUnwindTests.ChainInfoRejectsForeignAndForwardTargets;
var
  P1, P2: TWin64UnwindPlan;
  Root, Child, Later: TWin64UnwindFunction;
  M: TBytes;
  R: TWin64RuntimeFunctionArray;
begin
  P1 := TWin64UnwindPlan.Create;
  P2 := TWin64UnwindPlan.Create;
  try
    Root := P1.AddFunction(0).EndFunction(10).EndProlog(0);
    Child := P2.AddFunction(0).EndFunction(5).EndProlog(0).ChainTo(Root);
    ExpectError('foreign chain target', procedure begin P2.Build(5, 8, M, R); end);
  finally
    P2.Free;
    P1.Free;
  end;

  P1 := TWin64UnwindPlan.Create;
  try
    Child := P1.AddFunction(0).EndFunction(5).EndProlog(0);
    Later := P1.AddFunction(10).EndFunction(15).EndProlog(0);
    Child.ChainTo(Later);
    ExpectError('forward chain target', procedure begin P1.Build(15, 16, M, R); end);
  finally
    P1.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ChainInfoRejectsOverlappingSiblings;
var
  P: TWin64UnwindPlan;
  Root, Child1, Child2: TWin64UnwindFunction;
  M: TBytes;
  R: TWin64RuntimeFunctionArray;
begin
  P := TWin64UnwindPlan.Create;
  try
    Root := P.AddFunction(0).EndFunction(100).EndProlog(0);
    Child1 := P.AddFunction(10).EndFunction(60).EndProlog(0).ChainTo(Root);
    Child2 := P.AddFunction(20).EndFunction(70).EndProlog(0).ChainTo(Root);
    ExpectError('overlapping sibling chains', procedure begin P.Build(100, 100, M, R); end);
  finally
    P.Free;
  end;
end;

procedure TNativeAsmUnwindTests.ChainInfoMultipleShrinkWrapMetadata;
var
  P: TWin64UnwindPlan;
  Root, Child1, Child2: TWin64UnwindFunction;
  M: TBytes;
  R: TWin64RuntimeFunctionArray;
  U1, U2: Integer;
begin
  P := TWin64UnwindPlan.Create;
  try
    Root := P.AddFunction(0).EndFunction(100).EndProlog(0);
    Child1 := P.AddFunction(10).EndFunction(80).EndProlog(0).ChainTo(Root);
    Child2 := P.AddFunction(20).EndFunction(40).EndProlog(0).ChainTo(Child1);
    P.Build(100, 100, M, R);
    Assert.AreEqual(NativeInt(3), Length(R));
    U1 := Integer(R[1].UnwindData - 100);
    U2 := Integer(R[2].UnwindData - 100);
    Assert.AreEqual(Byte(4), Byte(M[U1] shr 3));
    Assert.AreEqual(Cardinal(R[0].BeginAddress), PCardinal(@M[U1 + 4])^);
    Assert.AreEqual(Cardinal(R[0].EndAddress), PCardinal(@M[U1 + 8])^);
    Assert.AreEqual(Cardinal(R[0].UnwindData), PCardinal(@M[U1 + 12])^);
    Assert.AreEqual(Byte(4), Byte(M[U2] shr 3));
    Assert.AreEqual(Cardinal(R[1].BeginAddress), PCardinal(@M[U2 + 4])^);
    Assert.AreEqual(Cardinal(R[1].EndAddress), PCardinal(@M[U2 + 8])^);
    Assert.AreEqual(Cardinal(R[1].UnwindData), PCardinal(@M[U2 + 12])^);
  finally
    P.Free;
  end;
end;


procedure TNativeAsmUnwindTests.GrowableRegistrationGrowthAndRemoval;
var
  Mem: Pointer;
  G: TWin64GrowableUnwindRegistration;
  A: TWin64RuntimeFunctionArray;
  E: PWin64RuntimeFunction;
  ImageBase: UInt64;
begin
  Mem := VirtualAlloc(nil, 4096, MEM_COMMIT or MEM_RESERVE, PAGE_READWRITE);
  Assert.IsTrue(Mem <> nil);
  G := nil;
  try
    PByte(NativeUInt(Mem) + 512)^ := 1;
    PByte(NativeUInt(Mem) + 513)^ := 0;
    PByte(NativeUInt(Mem) + 514)^ := 0;
    PByte(NativeUInt(Mem) + 515)^ := 0;
    PByte(NativeUInt(Mem) + 516)^ := 1;
    PByte(NativeUInt(Mem) + 517)^ := 0;
    PByte(NativeUInt(Mem) + 518)^ := 0;
    PByte(NativeUInt(Mem) + 519)^ := 0;
    G := TWin64GrowableUnwindRegistration.Create(Mem, 4096, 4);
    ImageBase := 0;
    Assert.IsTrue(NativeRtlLookupFunctionEntry(UInt64(NativeUInt(Mem)), @ImageBase, nil) = nil);
    SetLength(A, 1);
    A[0].BeginAddress := 0;
    A[0].EndAddress := 1;
    A[0].UnwindData := 512;
    G.AddEntries(A);
    Assert.AreEqual(Cardinal(1), G.EntryCount);
    ImageBase := 0;
    E := NativeRtlLookupFunctionEntry(UInt64(NativeUInt(Mem)), @ImageBase, nil);
    Assert.IsTrue(E <> nil);
    Assert.AreEqual(UInt64(NativeUInt(Mem)), ImageBase);
    Assert.AreEqual(Cardinal(0), E^.BeginAddress);
    A[0].BeginAddress := 16;
    A[0].EndAddress := 17;
    A[0].UnwindData := 516;
    G.AddEntries(A);
    Assert.AreEqual(Cardinal(2), G.EntryCount);
    ImageBase := 0;
    E := NativeRtlLookupFunctionEntry(UInt64(NativeUInt(Mem) + 16), @ImageBase, nil);
    Assert.IsTrue(E <> nil);
    Assert.AreEqual(Cardinal(16), E^.BeginAddress);
    G.Unregister;
    Assert.IsFalse(G.Registered);
    ExpectError('growable append after unregister', procedure begin G.AddEntries(A); end);
    ImageBase := 0;
    Assert.IsTrue(NativeRtlLookupFunctionEntry(UInt64(NativeUInt(Mem)), @ImageBase, nil) = nil);
  finally
    G.Free;
    VirtualFree(Mem, 0, MEM_RELEASE);
  end;
end;

procedure TNativeAsmUnwindTests.GrowableRegistrationValidation;
var
  Mem: Pointer;
  G: TWin64GrowableUnwindRegistration;
  A: TWin64RuntimeFunctionArray;
begin
  Mem := VirtualAlloc(nil, 4096, MEM_COMMIT or MEM_RESERVE, PAGE_READWRITE);
  Assert.IsTrue(Mem <> nil);
  try
    G := TWin64GrowableUnwindRegistration.Create(Mem, 4096, 2);
    try
      SetLength(A, 0);
      ExpectError('growable empty append', procedure begin G.AddEntries(A); end);
      SetLength(A, 2);
      A[0].BeginAddress := 16; A[0].EndAddress := 17; A[0].UnwindData := 512;
      A[1].BeginAddress := 8; A[1].EndAddress := 9; A[1].UnwindData := 516;
      ExpectError('growable unsorted append', procedure begin G.AddEntries(A); end);
      SetLength(A, 1);
      A[0].BeginAddress := 0; A[0].EndAddress := 4097; A[0].UnwindData := 512;
      ExpectError('growable range overflow', procedure begin G.AddEntries(A); end);
      A[0].BeginAddress := 0; A[0].EndAddress := 1; A[0].UnwindData := 4096;
      ExpectError('growable unwind range overflow', procedure begin G.AddEntries(A); end);
      A[0].BeginAddress := 0; A[0].EndAddress := 1; A[0].UnwindData := 512;
      G.AddEntries(A);
      A[0].BeginAddress := 0; A[0].EndAddress := 1; A[0].UnwindData := 516;
      ExpectError('growable backward append', procedure begin G.AddEntries(A); end);
      A[0].BeginAddress := 16; A[0].EndAddress := 17; A[0].UnwindData := 516;
      G.AddEntries(A);
      A[0].BeginAddress := 32; A[0].EndAddress := 33; A[0].UnwindData := 520;
      ExpectError('growable capacity', procedure begin G.AddEntries(A); end);
    finally
      G.Free;
    end;
  finally
    VirtualFree(Mem, 0, MEM_RELEASE);
  end;
end;

procedure TNativeAsmUnwindTests.GrowableCacheExecutionAndLookup;
var
  C: TWin64GrowableJitCache;
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  E: TExecutableCode;
  R: PWin64RuntimeFunction;
  ImageBase: UInt64;
begin
  C := TWin64GrowableJitCache.Create;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0);
    B.Mov(RAX, 42).Ret;
    F.EndFunction(B.CodeSize).EndProlog(0);
    E := C.AddBuilderWithUnwind(B, P);
    try
      Assert.AreEqual(UInt64(42), E.Run);
      Assert.IsTrue(E.HasUnwindInfo);
      Assert.AreEqual(Cardinal(1), C.RegisteredFunctionCount);
      Assert.AreEqual(1, C.RegionCount);
      ImageBase := 0;
      R := NativeRtlLookupFunctionEntry(UInt64(NativeUInt(E.EntryPoint)), @ImageBase, nil);
      Assert.IsTrue(R <> nil);
      Assert.IsTrue(ImageBase <= UInt64(NativeUInt(E.EntryPoint)));
      Assert.AreEqual(Cardinal(NativeUInt(E.EntryPoint) - NativeUInt(ImageBase)), R^.BeginAddress);
    finally
      E.Free;
    end;
  finally
    P.Free;
    B.Free;
    C.Free;
  end;
end;

procedure TNativeAsmUnwindTests.GrowableCacheAppendLifetime;
var
  C: TWin64GrowableJitCache;
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  E1, E2: TExecutableCode;
  A1, A2: UInt64;
  ImageBase: UInt64;
begin
  C := TWin64GrowableJitCache.Create;
  E1 := nil; E2 := nil;
  try
    B := TAsmBuilder.New; P := TWin64UnwindPlan.Create;
    try
      F := P.AddFunction(0); B.Mov(RAX, 11).Ret; F.EndFunction(B.CodeSize).EndProlog(0);
      E1 := C.AddBuilderWithUnwind(B, P);
    finally P.Free; B.Free; end;
    B := TAsmBuilder.New; P := TWin64UnwindPlan.Create;
    try
      F := P.AddFunction(0); B.Mov(RAX, 22).Ret; F.EndFunction(B.CodeSize).EndProlog(0);
      E2 := C.AddBuilderWithUnwind(B, P);
    finally P.Free; B.Free; end;
    Assert.AreEqual(UInt64(11), E1.Run);
    Assert.AreEqual(UInt64(22), E2.Run);
    Assert.AreEqual(Cardinal(2), C.RegisteredFunctionCount);
    A1 := UInt64(NativeUInt(E1.EntryPoint)); A2 := UInt64(NativeUInt(E2.EntryPoint));
    E1.Free; E1 := nil;
    ImageBase := 0;
    Assert.IsTrue(NativeRtlLookupFunctionEntry(A1, @ImageBase, nil) <> nil);
    ImageBase := 0;
    Assert.IsTrue(NativeRtlLookupFunctionEntry(A2, @ImageBase, nil) <> nil);
  finally
    E2.Free;
    E1.Free;
    C.Free;
  end;
  ImageBase := 0;
  Assert.IsTrue(NativeRtlLookupFunctionEntry(A1, @ImageBase, nil) = nil);
  ImageBase := 0;
  Assert.IsTrue(NativeRtlLookupFunctionEntry(A2, @ImageBase, nil) = nil);
end;

procedure TNativeAsmUnwindTests.GrowableCacheRegionRollover;
var
  C: TWin64GrowableJitCache;
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  E1, E2: TExecutableCode;
begin
  C := TWin64GrowableJitCache.Create(DefaultJitChunkSize, 1);
  E1 := nil; E2 := nil;
  try
    B := TAsmBuilder.New; P := TWin64UnwindPlan.Create;
    try F := P.AddFunction(0); B.Mov(RAX, 1).Ret; F.EndFunction(B.CodeSize).EndProlog(0); E1 := C.AddBuilderWithUnwind(B, P); finally P.Free; B.Free; end;
    B := TAsmBuilder.New; P := TWin64UnwindPlan.Create;
    try F := P.AddFunction(0); B.Mov(RAX, 2).Ret; F.EndFunction(B.CodeSize).EndProlog(0); E2 := C.AddBuilderWithUnwind(B, P); finally P.Free; B.Free; end;
    Assert.AreEqual(2, C.RegionCount);
    Assert.AreEqual(Cardinal(2), C.RegisteredFunctionCount);
    Assert.AreEqual(UInt64(1), E1.Run);
    Assert.AreEqual(UInt64(2), E2.Run);
  finally E2.Free; E1.Free; C.Free; end;
end;

procedure TNativeAsmUnwindTests.GrowableCacheExceptionHandler;
var
  C: TWin64GrowableJitCache;
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  E: TExecutableCode;
  Caught: Boolean;
begin
  ResetHandlerState;
  C := TWin64GrowableJitCache.Create;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0); EmitStandardFrame(B, F, 32); B.Call(Pointer(@RaiseProbe)).Nop.Epilog.Ret;
    F.EndFunction(B.CodeSize).ExceptionHandler(Pointer(@ProbeExceptionHandler), MakeHandlerData($71));
    E := C.AddBuilderWithUnwind(B, P);
    try
      Caught := False;
      try E.Run; except on X: EUnwindProbe do Caught := True; end;
      Assert.IsTrue(Caught);
      Assert.AreEqual(1, GHandlerCalls);
      Assert.AreEqual(Byte($71), GHandlerTags[0]);
    finally E.Free; end;
  finally P.Free; B.Free; C.Free; end;
end;

procedure TNativeAsmUnwindTests.GrowableCacheUnwindHandler;
var
  C: TWin64GrowableJitCache;
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  E: TExecutableCode;
  Caught: Boolean;
begin
  ResetHandlerState;
  C := TWin64GrowableJitCache.Create;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0); EmitStandardFrame(B, F, 32); B.Call(Pointer(@RaiseProbe)).Nop.Epilog.Ret;
    F.EndFunction(B.CodeSize).UnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($72));
    E := C.AddBuilderWithUnwind(B, P);
    try
      Caught := False;
      try E.Run; except on X: EUnwindProbe do Caught := True; end;
      Assert.IsTrue(Caught);
      Assert.AreEqual(1, GUnwindHandlerCalls);
      Assert.AreEqual(1, GUnwindPassCalls);
      Assert.AreEqual(Byte($72), GUnwindTags[0]);
    finally E.Free; end;
  finally P.Free; B.Free; C.Free; end;
end;

procedure TNativeAsmUnwindTests.GrowableCacheCombinedHandler;
var
  C: TWin64GrowableJitCache;
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  E: TExecutableCode;
  Caught: Boolean;
begin
  ResetHandlerState;
  C := TWin64GrowableJitCache.Create;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0); EmitStandardFrame(B, F, 32); B.Call(Pointer(@RaiseProbe)).Nop.Epilog.Ret;
    F.EndFunction(B.CodeSize).ExceptionAndUnwindHandler(Pointer(@ProbeUnwindHandler), MakeHandlerData($73));
    E := C.AddBuilderWithUnwind(B, P);
    try
      Caught := False;
      try E.Run; except on X: EUnwindProbe do Caught := True; end;
      Assert.IsTrue(Caught);
      Assert.AreEqual(2, GUnwindHandlerCalls);
      Assert.AreEqual(1, GUnwindSearchCalls);
      Assert.AreEqual(1, GUnwindPassCalls);
      Assert.AreEqual(Byte($73), GUnwindTags[0]);
      Assert.AreEqual(Byte($73), GUnwindTags[1]);
    finally E.Free; end;
  finally P.Free; B.Free; C.Free; end;
end;

procedure TNativeAsmUnwindTests.GrowableCacheChainInfo;
var
  C: TWin64GrowableJitCache;
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  Root, Child: TWin64UnwindFunction;
  E: TExecutableCode;
  ChildBegin, ChildEnd: Integer;
  Caught: Boolean;
begin
  ResetHandlerState;
  C := TWin64GrowableJitCache.Create;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    Root := P.AddFunction(0); B.Sub(RSP, 40); Root.AllocStack(B.CodeSize, 40).EndProlog(B.CodeSize);
    ChildBegin := B.CodeSize; B.Call(Pointer(@RaiseProbe)).Nop; ChildEnd := B.CodeSize; B.Add(RSP, 40).Ret;
    Root.EndFunction(B.CodeSize).ExceptionHandler(Pointer(@ProbeExceptionHandler), MakeHandlerData($74));
    Child := P.AddFunction(Cardinal(ChildBegin)).EndFunction(Cardinal(ChildEnd)).EndProlog(0).ChainTo(Root);
    E := C.AddBuilderWithUnwind(B, P);
    try
      Assert.AreEqual(Cardinal(2), C.RegisteredFunctionCount);
      Caught := False;
      try E.Run; except on X: EUnwindProbe do Caught := True; end;
      Assert.IsTrue(Caught);
      Assert.AreEqual(1, GHandlerCalls);
      Assert.AreEqual(Byte($74), GHandlerTags[0]);
    finally E.Free; end;
  finally P.Free; B.Free; C.Free; end;
end;

procedure TNativeAsmUnwindTests.GrowableCacheStress;
const
  Count = 64;
var
  C: TWin64GrowableJitCache;
  E: array[0..Count - 1] of TExecutableCode;
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  I: Integer;
begin
  FillChar(E, SizeOf(E), 0);
  C := TWin64GrowableJitCache.Create;
  try
    for I := 0 to Count - 1 do
    begin
      B := TAsmBuilder.New; P := TWin64UnwindPlan.Create;
      try F := P.AddFunction(0); B.Mov(RAX, I + 1).Ret; F.EndFunction(B.CodeSize).EndProlog(0); E[I] := C.AddBuilderWithUnwind(B, P); finally P.Free; B.Free; end;
    end;
    Assert.AreEqual(Cardinal(Count), C.RegisteredFunctionCount);
    Assert.IsTrue(C.RegionCount >= 4);
    for I := 0 to Count - 1 do Assert.AreEqual(UInt64(I + 1), E[I].Run);
  finally
    for I := 0 to Count - 1 do E[I].Free;
    C.Free;
  end;
end;

procedure TNativeAsmUnwindTests.GrowableCacheSmc;
var
  C: TWin64GrowableJitCache;
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  E: TExecutableCode;
begin
  C := TWin64GrowableJitCache.Create;
  B := TAsmBuilder.New; P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0); B.Mov(RAX, 99).Ret; F.EndFunction(B.CodeSize).EndProlog(0);
    E := C.AddBuilderWithUnwind(B, P, True);
    try Assert.IsTrue(E.IsExecutable); Assert.AreEqual(UInt64(99), E.Run); finally E.Free; end;
  finally P.Free; B.Free; C.Free; end;
end;

procedure TNativeAsmUnwindTests.GrowableCacheRejectsInvalidInput;
var
  C: TWin64GrowableJitCache;
  P: TWin64UnwindPlan;
  Code: TBytes;
  Raised: Boolean;
begin
  C := nil;
  Raised := False;
  try C := TWin64GrowableJitCache.Create(4096, 0); C.Free; except on E: EAsmError do Raised := True; end;
  Assert.IsTrue(Raised);
  C := TWin64GrowableJitCache.Create(4096, 1);
  try
    SetLength(Code, 1); Code[0] := $C3;
    Raised := False;
    try C.AddCodeWithUnwind(Code, nil); except on E: EAsmError do Raised := True; end;
    Assert.IsTrue(Raised);
    P := TWin64UnwindPlan.Create;
    try
      Raised := False;
      try C.AddCodeWithUnwind(Code, P); except on E: EAsmError do Raised := True; end;
      Assert.IsTrue(Raised);
    finally P.Free; end;
    SetLength(Code, 2); Code[0] := $C3; Code[1] := $C3;
    P := TWin64UnwindPlan.Create;
    try
      P.AddFunction(0).EndFunction(1).EndProlog(0);
      P.AddFunction(1).EndFunction(2).EndProlog(0);
      Raised := False;
      try C.AddCodeWithUnwind(Code, P); except on E: EAsmError do Raised := True; end;
      Assert.IsTrue(Raised);
      Assert.AreEqual(0, C.RegionCount);
      Assert.AreEqual(Cardinal(0), C.RegisteredFunctionCount);
    finally P.Free; end;
  finally C.Free; end;
end;


procedure TNativeAsmUnwindTests.GrowableCacheInvalidatesOutstandingCode;
var
  C: TWin64GrowableJitCache;
  B: TAsmBuilder;
  P: TWin64UnwindPlan;
  F: TWin64UnwindFunction;
  E: TExecutableCode;
begin
  C := TWin64GrowableJitCache.Create;
  B := TAsmBuilder.New;
  P := TWin64UnwindPlan.Create;
  try
    F := P.AddFunction(0); B.Mov(RAX, 77).Ret; F.EndFunction(B.CodeSize).EndProlog(0);
    E := C.AddBuilderWithUnwind(B, P);
  finally P.Free; B.Free; end;
  try
    Assert.AreEqual(UInt64(77), E.Run);
    C.Free; C := nil;
    Assert.IsTrue(E.EntryPoint = nil);
    Assert.IsFalse(E.IsExecutable);
    Assert.IsFalse(E.HasUnwindInfo);
  finally
    E.Free;
    C.Free;
  end;
end;

initialization
  TDUnitX.RegisterTestFixture(TNativeAsmUnwindTests);

end.
