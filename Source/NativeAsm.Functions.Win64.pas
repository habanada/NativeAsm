{ NativeASM | Copyright (c) 2026 Selahattin Erkoc }
{ SPDX-License-Identifier: MIT }
unit NativeAsm.Functions.Win64;

{$ALIGN ON}
{$MINENUMSIZE 4}

interface

uses
  System.SysUtils,
  NativeAsm.Types,
  NativeAsm.Builder,
  NativeAsm.Abi.Win64,
  NativeAsm.Unwind.Win64;

type
  EWin64FunctionFrameError = class(Exception);

  TWin64StackSlot = record
  private
    FID: Integer;
  public
    class function Invalid: TWin64StackSlot; static; inline;
    function IsValid: Boolean; inline;
    property ID: Integer read FID;
  end;

  TWin64FunctionFrame = class
  private type
    TLocalSlotInfo = record
      Size: Integer;
      Alignment: Integer;
      Offset: Integer;
    end;
  private
    FSlots: array of TLocalSlotInfo;
    FPreservedGprs: TRegIDSet;
    FPreservedXmm: TXmmRegisterMask;
    FXmmOffsets: array[0..15] of Integer;
    FGprPushCodeOffsets: array[0..16] of Integer;
    FXmmSaveCodeOffsets: array[0..15] of Integer;
    FAllocCodeOffset: Integer;
    FHasCalls: Boolean;
    FFinalized: Boolean;
    FPrologEmitted: Boolean;
    FEpilogEmitted: Boolean;
    FShadowSpaceSize: Integer;
    FFixedStackSize: Integer;
    FPrologStartOffset: Integer;
    FPrologSize: Integer;
    FFunctionEndOffset: Integer;
    class function AlignUp(Value, Alignment: Integer): Integer; static;
    class function Reg64(Reg: TRegID): TRegister; static;
    function GprSaveCount: Integer;
    procedure EnsureMutable;
    procedure EnsureFinalized;
    procedure ValidateSlot(const Slot: TWin64StackSlot);
  public
    constructor Create;
    function AddLocal(Size: Integer; Alignment: Integer = 8): TWin64StackSlot;
    function PreserveGpr(Reg: TRegID): TWin64FunctionFrame;
    function PreserveXmm(Index: Integer): TWin64FunctionFrame;
    function CallsOtherFunctions: TWin64FunctionFrame;
    function FinalizeLayout: TWin64FunctionFrame;
    function LocalOffset(const Slot: TWin64StackSlot): Integer;
    function LocalMemory(const Slot: TWin64StackSlot; Size: TOperandSize = szUnspecified): TMemory;
    function XmmSaveOffset(Index: Integer): Integer;
    procedure EmitProlog(Builder: TAsmBuilder);
    procedure EmitEpilog(Builder: TAsmBuilder);
    function AddUnwindFunction(Plan: TWin64UnwindPlan): TWin64UnwindFunction;
    property HasCalls: Boolean read FHasCalls;
    property ShadowSpaceSize: Integer read FShadowSpaceSize;
    property FixedStackSize: Integer read FFixedStackSize;
    property PrologStartOffset: Integer read FPrologStartOffset;
    property PrologSize: Integer read FPrologSize;
    property FunctionEndOffset: Integer read FFunctionEndOffset;
  end;

implementation

uses
  NativeAsm.Simd.Types,
  NativeAsm.Simd.Encoder;

const
  CNonVolatileGprs: array[0..7] of TRegID = (
    ridRBX, ridRBP, ridRSI, ridRDI, ridR12, ridR13, ridR14, ridR15
  );

class function TWin64StackSlot.Invalid: TWin64StackSlot;
begin
  Result.FID := 0;
end;

function TWin64StackSlot.IsValid: Boolean;
begin
  Result := FID > 0;
end;

constructor TWin64FunctionFrame.Create;
var
  I: Integer;
begin
  inherited Create;
  for I := 0 to High(FXmmOffsets) do
  begin
    FXmmOffsets[I] := -1;
    FXmmSaveCodeOffsets[I] := -1;
  end;
  for I := 0 to High(FGprPushCodeOffsets) do FGprPushCodeOffsets[I] := -1;
  FAllocCodeOffset := -1;
  FPrologStartOffset := -1;
  FFunctionEndOffset := -1;
end;

class function TWin64FunctionFrame.AlignUp(Value, Alignment: Integer): Integer;
begin
  if Value > MaxInt - (Alignment - 1) then raise EWin64FunctionFrameError.Create('Win64 frame size overflow');
  Result := (Value + Alignment - 1) and not (Alignment - 1);
end;

class function TWin64FunctionFrame.Reg64(Reg: TRegID): TRegister;
begin
  Result.ID := Reg;
  Result.RegType := rt64;
end;

function TWin64FunctionFrame.GprSaveCount: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := Low(CNonVolatileGprs) to High(CNonVolatileGprs) do
    if CNonVolatileGprs[I] in FPreservedGprs then Inc(Result);
end;

procedure TWin64FunctionFrame.EnsureMutable;
begin
  if FFinalized then raise EWin64FunctionFrameError.Create('Win64 frame layout is already finalized');
end;

procedure TWin64FunctionFrame.EnsureFinalized;
begin
  if not FFinalized then FinalizeLayout;
end;

procedure TWin64FunctionFrame.ValidateSlot(const Slot: TWin64StackSlot);
begin
  if (not Slot.IsValid) or (Slot.FID > Length(FSlots)) then raise EWin64FunctionFrameError.Create('Invalid Win64 stack slot');
end;

function TWin64FunctionFrame.AddLocal(Size, Alignment: Integer): TWin64StackSlot;
begin
  EnsureMutable;
  if Size <= 0 then raise EWin64FunctionFrameError.CreateFmt('Local size %d must be positive', [Size]);
  if not (Alignment in [1, 2, 4, 8, 16]) then raise EWin64FunctionFrameError.CreateFmt('Local alignment %d must be 1, 2, 4, 8, or 16', [Alignment]);
  SetLength(FSlots, Length(FSlots) + 1);
  FSlots[High(FSlots)].Size := Size;
  FSlots[High(FSlots)].Alignment := Alignment;
  FSlots[High(FSlots)].Offset := -1;
  Result.FID := Length(FSlots);
end;

function TWin64FunctionFrame.PreserveGpr(Reg: TRegID): TWin64FunctionFrame;
begin
  EnsureMutable;
  if not TWin64AbiValidator.RequiresPreservationGpr(Reg) then raise EWin64FunctionFrameError.CreateFmt('Register %d is not a preservable Win64 nonvolatile GPR', [Ord(Reg)]);
  Include(FPreservedGprs, Reg);
  Result := Self;
end;

function TWin64FunctionFrame.PreserveXmm(Index: Integer): TWin64FunctionFrame;
begin
  EnsureMutable;
  if not TWin64AbiValidator.RequiresPreservationXmm(Index) then raise EWin64FunctionFrameError.CreateFmt('XMM%d is not a preservable Win64 nonvolatile XMM register', [Index]);
  FPreservedXmm := FPreservedXmm or TWin64AbiValidator.Xmm(Index);
  Result := Self;
end;

function TWin64FunctionFrame.CallsOtherFunctions: TWin64FunctionFrame;
begin
  EnsureMutable;
  FHasCalls := True;
  Result := Self;
end;

function TWin64FunctionFrame.FinalizeLayout: TWin64FunctionFrame;
var
  I, Offset, DesiredRemainder, Pad: Integer;
  Mask: TXmmRegisterMask;
begin
  if FFinalized then
  begin
    Result := Self;
    Exit;
  end;
  FShadowSpaceSize := 0;
  if FHasCalls then FShadowSpaceSize := 32;
  Offset := FShadowSpaceSize;
  for I := 0 to High(FSlots) do
  begin
    Offset := AlignUp(Offset, FSlots[I].Alignment);
    FSlots[I].Offset := Offset;
    if FSlots[I].Size > MaxInt - Offset then raise EWin64FunctionFrameError.Create('Win64 frame size overflow');
    Inc(Offset, FSlots[I].Size);
  end;
  for I := 6 to 15 do
  begin
    Mask := TWin64AbiValidator.Xmm(I);
    if (FPreservedXmm and Mask) <> 0 then
    begin
      Offset := AlignUp(Offset, 16);
      FXmmOffsets[I] := Offset;
      if Offset > MaxInt - 16 then raise EWin64FunctionFrameError.Create('Win64 frame size overflow');
      Inc(Offset, 16);
    end;
  end;
  if (Offset = 0) and (GprSaveCount = 0) then
    FFixedStackSize := 0
  else
  begin
    if (GprSaveCount and 1) = 0 then DesiredRemainder := 8 else DesiredRemainder := 0;
    Pad := (DesiredRemainder - (Offset and 15) + 16) and 15;
    if Offset > MaxInt - Pad then raise EWin64FunctionFrameError.Create('Win64 frame size overflow');
    FFixedStackSize := Offset + Pad;
  end;
  if FFixedStackSize >= 4096 then raise EWin64FunctionFrameError.CreateFmt('Win64 fixed stack allocation %d requires stack probing', [FFixedStackSize]);
  FFinalized := True;
  Result := Self;
end;

function TWin64FunctionFrame.LocalOffset(const Slot: TWin64StackSlot): Integer;
begin
  EnsureFinalized;
  ValidateSlot(Slot);
  Result := FSlots[Slot.FID - 1].Offset;
end;

function TWin64FunctionFrame.LocalMemory(const Slot: TWin64StackSlot; Size: TOperandSize): TMemory;
begin
  Result := TMemory.Create(ridRSP, LocalOffset(Slot), Size);
end;

function TWin64FunctionFrame.XmmSaveOffset(Index: Integer): Integer;
begin
  EnsureFinalized;
  if (Index < 6) or (Index > 15) or (FXmmOffsets[Index] < 0) then raise EWin64FunctionFrameError.CreateFmt('XMM%d is not preserved by this frame', [Index]);
  Result := FXmmOffsets[Index];
end;

procedure TWin64FunctionFrame.EmitProlog(Builder: TAsmBuilder);
var
  I: Integer;
  XmmReg: TSimdRegister;
  Operands: array[0..1] of TSimdOperand;
begin
  if Builder = nil then raise EWin64FunctionFrameError.Create('Builder is nil');
  EnsureFinalized;
  if FPrologEmitted then raise EWin64FunctionFrameError.Create('Win64 frame prolog was already emitted');
  FPrologStartOffset := Builder.CodeSize;
  for I := Low(CNonVolatileGprs) to High(CNonVolatileGprs) do
    if CNonVolatileGprs[I] in FPreservedGprs then
    begin
      Builder.Push(TOperand(Reg64(CNonVolatileGprs[I])));
      FGprPushCodeOffsets[Ord(CNonVolatileGprs[I])] := Builder.CodeSize - FPrologStartOffset;
    end;
  if FFixedStackSize <> 0 then
  begin
    Builder.Sub(TOperand(RSP), FFixedStackSize);
    FAllocCodeOffset := Builder.CodeSize - FPrologStartOffset;
  end;
  for I := 6 to 15 do
    if FXmmOffsets[I] >= 0 then
    begin
      XmmReg.ID := Byte(I);
      XmmReg.Kind := srkXmm;
      Operands[0] := OWordPtr(ridRSP, FXmmOffsets[I]);
      Operands[1] := XmmReg;
      TSimdInstructionEncoder.Encode(Builder, 'movdqu', Operands);
      FXmmSaveCodeOffsets[I] := Builder.CodeSize - FPrologStartOffset;
    end;
  FPrologSize := Builder.CodeSize - FPrologStartOffset;
  if FPrologSize > 255 then raise EWin64FunctionFrameError.CreateFmt('Win64 prolog size %d exceeds 255 bytes', [FPrologSize]);
  FPrologEmitted := True;
end;

procedure TWin64FunctionFrame.EmitEpilog(Builder: TAsmBuilder);
var
  I: Integer;
  XmmReg: TSimdRegister;
  Operands: array[0..1] of TSimdOperand;
begin
  if Builder = nil then raise EWin64FunctionFrameError.Create('Builder is nil');
  if not FPrologEmitted then raise EWin64FunctionFrameError.Create('Win64 frame prolog has not been emitted');
  if FEpilogEmitted then raise EWin64FunctionFrameError.Create('Win64 frame epilog was already emitted');
  for I := 15 downto 6 do
    if FXmmOffsets[I] >= 0 then
    begin
      XmmReg.ID := Byte(I);
      XmmReg.Kind := srkXmm;
      Operands[0] := XmmReg;
      Operands[1] := OWordPtr(ridRSP, FXmmOffsets[I]);
      TSimdInstructionEncoder.Encode(Builder, 'movdqu', Operands);
    end;
  if FFixedStackSize <> 0 then Builder.Add(TOperand(RSP), FFixedStackSize);
  for I := High(CNonVolatileGprs) downto Low(CNonVolatileGprs) do
    if CNonVolatileGprs[I] in FPreservedGprs then Builder.Pop(TOperand(Reg64(CNonVolatileGprs[I])));
  Builder.Ret;
  FFunctionEndOffset := Builder.CodeSize;
  FEpilogEmitted := True;
end;

function TWin64FunctionFrame.AddUnwindFunction(Plan: TWin64UnwindPlan): TWin64UnwindFunction;
var
  I: Integer;
begin
  if Plan = nil then raise EWin64FunctionFrameError.Create('Win64 unwind plan is nil');
  if not FPrologEmitted then raise EWin64FunctionFrameError.Create('Win64 frame prolog has not been emitted');
  if not FEpilogEmitted then raise EWin64FunctionFrameError.Create('Win64 frame epilog has not been emitted');
  Result := Plan.AddFunction(Cardinal(FPrologStartOffset));
  for I := Low(CNonVolatileGprs) to High(CNonVolatileGprs) do
    if CNonVolatileGprs[I] in FPreservedGprs then
      Result.PushNonVol(FGprPushCodeOffsets[Ord(CNonVolatileGprs[I])], CNonVolatileGprs[I]);
  if FFixedStackSize <> 0 then
    Result.AllocStack(FAllocCodeOffset, Cardinal(FFixedStackSize));
  for I := 6 to 15 do
    if FXmmOffsets[I] >= 0 then
      Result.SaveXmm128(FXmmSaveCodeOffsets[I], I, Cardinal(FXmmOffsets[I]));
  Result.EndProlog(FPrologSize).EndFunction(Cardinal(FFunctionEndOffset));
end;

end.
