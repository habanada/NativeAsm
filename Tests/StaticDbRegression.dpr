{ NativeASM | Copyright (c) 2026 Selahattin Erkoc }
{ SPDX-License-Identifier: MIT }
program StaticDbRegression;

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  NativeAsm.Types,
  NativeAsm.Builder,
  NativeAsm.InstructionDB;

procedure AssertBytes(const Name: string; const Actual: TBytes;
  const Expected: array of Byte);
var
  I: Integer;
begin
  if Length(Actual) <> Length(Expected) then
    raise Exception.CreateFmt('%s: length %d <> expected %d',
      [Name, Length(Actual), Length(Expected)]);
  for I := 0 to High(Expected) do
    if Actual[I] <> Expected[I] then
      raise Exception.CreateFmt('%s: byte[%d]=$%.2x <> expected $%.2x',
        [Name, I, Actual[I], Expected[I]]);
end;

procedure Check(const Name: string; B: TAsmBuilder;
  const Expected: array of Byte);
begin
  try
    AssertBytes(Name, B.Build, Expected);
  finally
    B.Free;
  end;
end;

procedure TestCanonicalEncodings;
var
  B: TAsmBuilder;
  L: TLabel;
begin
  Check('mov rax,rbx', TAsmBuilder.New.Mov(RAX, RBX),
    [$48, $8B, $C3]);
  Check('mov rax,1', TAsmBuilder.New.Mov(RAX, 1),
    [$48, $C7, $C0, $01, $00, $00, $00]);

  // Small immediate prefers 83 /0 ib over the longer accumulator alternative.
  Check('add rax,1', TAsmBuilder.New.Add(RAX, 1),
    [$48, $83, $C0, $01]);
  // A larger immediate makes the accumulator opcode one byte shorter than 81 /0.
  Check('add rax,imm32', TAsmBuilder.New.Add(RAX, $12345678),
    [$48, $05, $78, $56, $34, $12]);

  Check('adc rax,rdx', TAsmBuilder.New.Adc(RAX, RDX),
    [$48, $13, $C2]);
  Check('sbb r9,r10', TAsmBuilder.New.Sbb(R9, R10),
    [$4D, $1B, $CA]);
  Check('mul r8', TAsmBuilder.New.Mul(R8),
    [$49, $F7, $E0]);
  Check('div r8', TAsmBuilder.New.Div_(R8),
    [$49, $F7, $F0]);
  Check('idiv r8', TAsmBuilder.New.Idiv(R8),
    [$49, $F7, $F8]);
  Check('bt rax,rcx', TAsmBuilder.New.Bt(RAX, RCX),
    [$48, $0F, $A3, $C8]);
  Check('bt qword [r8+r9*4+16],63', TAsmBuilder.New.Bt(QWordPtrSib(ridR8, ridR9, s4, 16), 63),
    [$4B, $0F, $BA, $64, $88, $10, $3F]);
  Check('btc rax,rcx', TAsmBuilder.New.Btc(RAX, RCX),
    [$48, $0F, $BB, $C8]);
  Check('btr r8,r9', TAsmBuilder.New.Btr(R8, R9),
    [$4D, $0F, $B3, $C8]);
  Check('bts rax,7', TAsmBuilder.New.Bts(RAX, 7),
    [$48, $0F, $BA, $E8, $07]);
  Check('bts [rcx],rdx', TAsmBuilder.New.Bts(TMemory.Create(ridRCX), RDX),
    [$48, $0F, $AB, $11]);
  Check('lock add qword [rcx],rdx', TAsmBuilder.New.Lock.Add(QWordPtr(ridRCX), RDX),
    [$F0, $48, $01, $11]);
  Check('lock bts qword [rcx],rdx', TAsmBuilder.New.Lock.Bts(QWordPtr(ridRCX), RDX),
    [$F0, $48, $0F, $AB, $11]);
  Check('cmpxchg rax,rcx', TAsmBuilder.New.Cmpxchg(RAX, RCX),
    [$48, $0F, $B1, $C8]);
  Check('lock cmpxchg qword [r8+8],r9', TAsmBuilder.New.Lock.Cmpxchg(QWordPtr(ridR8, 8), R9),
    [$F0, $4D, $0F, $B1, $48, $08]);
  Check('xadd rax,rcx', TAsmBuilder.New.Xadd(RAX, RCX),
    [$48, $0F, $C1, $C8]);
  Check('lock xadd qword [r8+8],r9', TAsmBuilder.New.Lock.Xadd(QWordPtr(ridR8, 8), R9),
    [$F0, $4D, $0F, $C1, $48, $08]);
  Check('cmpxchg8b qword [r8+16]', TAsmBuilder.New.Cmpxchg8b(QWordPtr(ridR8, 16)),
    [$41, $0F, $C7, $48, $10]);
  Check('lock cmpxchg16b oword [r8+16]', TAsmBuilder.New.Lock.Cmpxchg16b(TMemory.Create(ridR8, 16, sz128)),
    [$F0, $49, $0F, $C7, $48, $10]);
  Check('rep movsb', TAsmBuilder.New.Rep.Movsb, [$F3, $A4]);
  Check('rep movsw', TAsmBuilder.New.Rep.Movsw, [$66, $F3, $A5]);
  Check('rep movsd', TAsmBuilder.New.Rep.Movsd_, [$F3, $A5]);
  Check('rep movsq', TAsmBuilder.New.Rep.Movsq, [$F3, $48, $A5]);
  Check('rep stosq', TAsmBuilder.New.Rep.Stosq, [$F3, $48, $AB]);
  Check('lodsq', TAsmBuilder.New.Lodsq, [$48, $AD]);
  Check('repne scasb', TAsmBuilder.New.Repne.Scasb, [$F2, $AE]);
  Check('repe cmpsq', TAsmBuilder.New.Repe.Cmpsq, [$F3, $48, $A7]);
  Check('cqo', TAsmBuilder.New.Cqo,
    [$48, $99]);
  Check('cpuid', TAsmBuilder.New.Cpuid,
    [$0F, $A2]);
  Check('xgetbv', TAsmBuilder.New.Xgetbv,
    [$0F, $01, $D0]);
  Check('endbr64', TAsmBuilder.New.Endbr64,
    [$F3, $0F, $1E, $FA]);
  Check('rdrand rax', TAsmBuilder.New.Rdrand(RAX), [$48, $0F, $C7, $F0]);
  Check('rdseed r8', TAsmBuilder.New.Rdseed(R8), [$49, $0F, $C7, $F8]);
  Check('rdpid rax', TAsmBuilder.New.Rdpid(RAX), [$F3, $0F, $C7, $F8]);
  Check('rdpmc', TAsmBuilder.New.Rdpmc, [$0F, $33]);
  Check('rdfsbase r8', TAsmBuilder.New.Rdfsbase(R8), [$F3, $49, $0F, $AE, $C0]);
  Check('wrgsbase r8', TAsmBuilder.New.Wrgsbase(R8), [$F3, $49, $0F, $AE, $D8]);
  Check('clflush [r8+8]', TAsmBuilder.New.Clflush(TMemory.Create(ridR8, 8)), [$41, $0F, $AE, $78, $08]);
  Check('clflushopt [r8+8]', TAsmBuilder.New.Clflushopt(TMemory.Create(ridR8, 8)), [$66, $41, $0F, $AE, $78, $08]);
  Check('clwb [r8+8]', TAsmBuilder.New.Clwb(TMemory.Create(ridR8, 8)), [$66, $41, $0F, $AE, $70, $08]);
  Check('prefetchw [r8+8]', TAsmBuilder.New.Prefetchw(TMemory.Create(ridR8, 8)), [$41, $0F, $0D, $48, $08]);
  Check('prefetchwt1 [r8+8]', TAsmBuilder.New.Prefetchwt1(TMemory.Create(ridR8, 8)), [$41, $0F, $0D, $50, $08]);
  Check('serialize', TAsmBuilder.New.Serialize, [$0F, $01, $E8]);
  Check('rdpkru', TAsmBuilder.New.Rdpkru, [$0F, $01, $EE]);
  Check('wrpkru', TAsmBuilder.New.Wrpkru, [$0F, $01, $EF]);
  Check('int 80', TAsmBuilder.New.Int_($80), [$CD, $80]);
  Check('fxsave [rax]', TAsmBuilder.New.Fxsave(TMemory.Create(ridRAX)), [$0F, $AE, $00]);
  Check('fxsave64 [rax]', TAsmBuilder.New.Fxsave64(TMemory.Create(ridRAX)), [$48, $0F, $AE, $00]);
  Check('fxrstor [r8+16]', TAsmBuilder.New.Fxrstor(TMemory.Create(ridR8, 16)), [$41, $0F, $AE, $48, $10]);
  Check('fxrstor64 [r8+16]', TAsmBuilder.New.Fxrstor64(TMemory.Create(ridR8, 16)), [$49, $0F, $AE, $48, $10]);
  Check('xsave [rax]', TAsmBuilder.New.Xsave(TMemory.Create(ridRAX)), [$0F, $AE, $20]);
  Check('xsave64 [rax]', TAsmBuilder.New.Xsave64(TMemory.Create(ridRAX)), [$48, $0F, $AE, $20]);
  Check('xrstor [r8+32]', TAsmBuilder.New.Xrstor(TMemory.Create(ridR8, 32)), [$41, $0F, $AE, $68, $20]);
  Check('xrstor64 [r8+32]', TAsmBuilder.New.Xrstor64(TMemory.Create(ridR8, 32)), [$49, $0F, $AE, $68, $20]);
  Check('xsaveopt [rax]', TAsmBuilder.New.Xsaveopt(TMemory.Create(ridRAX)), [$0F, $AE, $30]);
  Check('xsaveopt64 [rax]', TAsmBuilder.New.Xsaveopt64(TMemory.Create(ridRAX)), [$48, $0F, $AE, $30]);
  Check('xsavec [rax]', TAsmBuilder.New.Xsavec(TMemory.Create(ridRAX)), [$0F, $C7, $20]);
  Check('xsavec64 [rax]', TAsmBuilder.New.Xsavec64(TMemory.Create(ridRAX)), [$48, $0F, $C7, $20]);
  Check('xsaves [rax]', TAsmBuilder.New.Xsaves(TMemory.Create(ridRAX)), [$0F, $C7, $28]);
  Check('xsaves64 [rax]', TAsmBuilder.New.Xsaves64(TMemory.Create(ridRAX)), [$48, $0F, $C7, $28]);
  Check('xrstors [r8+64]', TAsmBuilder.New.Xrstors(TMemory.Create(ridR8, 64)), [$41, $0F, $C7, $58, $40]);
  Check('xrstors64 [r8+64]', TAsmBuilder.New.Xrstors64(TMemory.Create(ridR8, 64)), [$49, $0F, $C7, $58, $40]);

  Check('xchg rax,rcx', TAsmBuilder.New.Xchg(RAX, RCX),
    [$48, $91]);
  Check('shl rax,1', TAsmBuilder.New.Shl_(RAX, 1),
    [$48, $D1, $E0]);
  Check('shl rax,2', TAsmBuilder.New.Shl_(RAX, 2),
    [$48, $C1, $E0, $02]);
  Check('shld rax,rcx,cl', TAsmBuilder.New.Shld(RAX, RCX, CL),
    [$48, $0F, $A5, $C8]);
  Check('shld qword [r8+r9*4+16],r10,cl', TAsmBuilder.New.Shld(QWordPtrSib(ridR8, ridR9, s4, 16), R10, CL),
    [$4F, $0F, $A5, $54, $88, $10]);
  Check('shrd rax,rcx,7', TAsmBuilder.New.Shrd(RAX, RCX, 7),
    [$48, $0F, $AC, $C8, $07]);
  Check('shrd [rcx],rdx,7', TAsmBuilder.New.Shrd(TMemory.Create(ridRCX), RDX, 7),
    [$48, $0F, $AC, $11, $07]);

  Check('setz r8b', TAsmBuilder.New.Setcc(cond_JE, R8B),
    [$41, $0F, $94, $C0]);
  Check('push r8', TAsmBuilder.New.Push(R8),
    [$41, $50]);
  Check('pop r8', TAsmBuilder.New.Pop(R8),
    [$41, $58]);

  Check('movzx rax,word [rcx]',
    TAsmBuilder.New.Movzx(RAX, WordPtr(ridRCX)),
    [$48, $0F, $B7, $01]);
  Check('lea ax,[rcx]',
    TAsmBuilder.New.Lea(AX, TMemory.Create(ridRCX)),
    [$66, $8D, $01]);

  Check('lfence', TAsmBuilder.New.Lfence,
    [$0F, $AE, $E8]);
  Check('rdtscp', TAsmBuilder.New.Rdtscp,
    [$0F, $01, $F9]);
  Check('ret 16', TAsmBuilder.New.Ret(16),
    [$C2, $10, $00]);
  Check('enter 4660,31', TAsmBuilder.New.Enter($1234, $1F),
    [$C8, $34, $12, $1F]);

  B := TAsmBuilder.New;
  try
    L := B.NewLabel;
    B.J(cond_JE, L).Nop.Bind(L);
    AssertBytes('jz rel32 fixup', B.Build,
      [$0F, $84, $01, $00, $00, $00, $90]);
  finally
    B.Free;
  end;

  B := TAsmBuilder.New;
  try
    L := B.NewLabel;
    B.Jrcxz(L).Nop.Bind(L);
    AssertBytes('jrcxz rel8 fixup', B.Build, [$E3, $01, $90]);
  finally
    B.Free;
  end;

  B := TAsmBuilder.New;
  try
    L := B.NewLabel;
    B.Loop(L).Nop.Bind(L);
    AssertBytes('loop rel8 fixup', B.Build, [$E2, $01, $90]);
  finally
    B.Free;
  end;

  B := TAsmBuilder.New;
  try
    L := B.NewLabel;
    B.Loope(L).Nop.Bind(L);
    AssertBytes('loope rel8 fixup', B.Build, [$E1, $01, $90]);
  finally
    B.Free;
  end;

  B := TAsmBuilder.New;
  try
    L := B.NewLabel;
    B.Loopne(L).Nop.Bind(L);
    AssertBytes('loopne rel8 fixup', B.Build, [$E0, $01, $90]);
  finally
    B.Free;
  end;
end;

procedure TestFailClosedValidation;
var
  B: TAsmBuilder;
  L: TLabel;
  Raised: Boolean;
begin
  // Source DB has no MOVZX r16,r/m16 form. Failure must happen before emission.
  B := TAsmBuilder.New;
  try
    Raised := False;
    try
      B.Movzx(AX, WordPtr(ridRCX));
    except
      on E: EArgumentException do Raised := True;
    end;
    if not Raised then
      raise Exception.Create('movzx ax,word [rcx] unexpectedly accepted');
    if B.CodeSize <> 0 then
      raise Exception.Create('movzx validation emitted partial bytes');
  finally
    B.Free;
  end;

  // Immediate-only memory operations must not infer qword from an unsized mem.
  B := TAsmBuilder.New;
  try
    Raised := False;
    try
      B.Add(TMemory.Create(ridRCX), 1);
    except
      on E: EArgumentException do Raised := True;
    end;
    if not Raised then
      raise Exception.Create('add [rcx],1 unexpectedly inferred a memory size');
    if B.CodeSize <> 0 then
      raise Exception.Create('unsized add validation emitted partial bytes');
  finally
    B.Free;
  end;

  B := TAsmBuilder.New;
  try
    Raised := False;
    try
      B.Div_(TMemory.Create(ridRCX));
    except
      on E: EArgumentException do Raised := True;
    end;
    if not Raised then
      raise Exception.Create('div [rcx] unexpectedly inferred a memory size');
    if B.CodeSize <> 0 then
      raise Exception.Create('unsized div validation emitted partial bytes');
  finally
    B.Free;
  end;

  B := TAsmBuilder.New;
  try
    Raised := False;
    try
      B.Bt(TMemory.Create(ridRCX), 1);
    except
      on E: EArgumentException do Raised := True;
    end;
    if not Raised then
      raise Exception.Create('bt [rcx],1 unexpectedly inferred a memory size');
    if B.CodeSize <> 0 then
      raise Exception.Create('unsized bt validation emitted partial bytes');
  finally
    B.Free;
  end;

  B := TAsmBuilder.New;
  try
    Raised := False;
    try
      B.Shld(RAX, RCX, 64);
    except
      on E: EArgumentOutOfRangeException do Raised := True;
    end;
    if not Raised then
      raise Exception.Create('shld rax,rcx,64 unexpectedly accepted');
    if B.CodeSize <> 0 then
      raise Exception.Create('shld count validation emitted partial bytes');
  finally
    B.Free;
  end;

  B := TAsmBuilder.New;
  try
    Raised := False;
    try
      B.Shrd(RAX, ECX, 1);
    except
      on E: EArgumentException do Raised := True;
    end;
    if not Raised then
      raise Exception.Create('shrd rax,ecx,1 unexpectedly accepted');
    if B.CodeSize <> 0 then
      raise Exception.Create('shrd width validation emitted partial bytes');
  finally
    B.Free;
  end;

  B := TAsmBuilder.New;
  try
    Raised := False;
    try
      B.Cmpxchg16b(TMemory.Create(ridRCX));
    except
      on E: EArgumentException do Raised := True;
    end;
    if not Raised then
      raise Exception.Create('cmpxchg16b unsized memory unexpectedly accepted');
    if B.CodeSize <> 0 then
      raise Exception.Create('cmpxchg16b validation emitted partial bytes');
  finally
    B.Free;
  end;

  B := TAsmBuilder.New;
  try
    Raised := False;
    try
      B.Repne.Movsb;
    except
      on E: EArgumentException do Raised := True;
    end;
    if not Raised then
      raise Exception.Create('repne movsb unexpectedly accepted');
    if B.CodeSize <> 0 then
      raise Exception.Create('repne movsb emitted partial bytes');
  finally
    B.Free;
  end;

  B := TAsmBuilder.New;
  try
    Raised := False;
    try
      B.Rdpid(EAX);
    except
      on E: EArgumentException do Raised := True;
    end;
    if not Raised then
      raise Exception.Create('rdpid eax unexpectedly accepted');
    if B.CodeSize <> 0 then
      raise Exception.Create('rdpid validation emitted partial bytes');
  finally
    B.Free;
  end;

  B := TAsmBuilder.New;
  try
    Raised := False;
    try
      B.Rdrand(AL);
    except
      on E: EArgumentException do Raised := True;
    end;
    if not Raised then
      raise Exception.Create('rdrand al unexpectedly accepted');
    if B.CodeSize <> 0 then
      raise Exception.Create('rdrand validation emitted partial bytes');
  finally
    B.Free;
  end;

  B := TAsmBuilder.New;
  try
    L := B.NewLabel;
    B.Jrcxz(L).Nop(128).Bind(L);
    Raised := False;
    try
      B.Build;
    except
      on E: ERangeError do Raised := True;
    end;
    if not Raised then
      raise Exception.Create('jrcxz forward rel8 overflow unexpectedly accepted');
  finally
    B.Free;
  end;
end;

begin
  try
    TInstructionDb.ValidateGeneratedDb;
    TestCanonicalEncodings;
    TestFailClosedValidation;
    Writeln('StaticDbRegression: OK');
  except
    on E: Exception do
    begin
      Writeln(E.ClassName, ': ', E.Message);
      ExitCode := 1;
    end;
  end;
end.
