unit NativeAsm.Oracle.Capstone;

interface

uses
  System.SysUtils, Winapi.Windows;

type
  TCapstoneDecoded = record
    Valid: Boolean;
    Size: Integer;
    Mnemonic: string;
    Operands: string;
  end;

  TCapstoneOracle = class
  private
    FLibrary: HMODULE;
    FHandle32: NativeUInt;
    FHandle64: NativeUInt;
    FVersion: string;
    FOpen: function(Arch: Integer; Mode: Cardinal; var Handle: NativeUInt): Integer; cdecl;
    FClose: function(var Handle: NativeUInt): Integer; cdecl;
    FDisasm: function(Handle: NativeUInt; Code: Pointer; CodeSize: NativeUInt; Address: UInt64; Count: NativeUInt; var Instruction: Pointer): NativeUInt; cdecl;
    FFree: procedure(Instruction: Pointer; Count: NativeUInt); cdecl;
    FGetVersion: function(Major, Minor: PInteger): Cardinal; cdecl;
    function ReadAscii(Data: PByte; Limit: Integer): string;
  public
    constructor Create(const LibraryPath: string);
    destructor Destroy; override;
    function Decode(const Code: TBytes; Address: UInt64; Is32: Boolean): TCapstoneDecoded;
    property Version: string read FVersion;
  end;

implementation

function TCapstoneOracle.ReadAscii(Data: PByte; Limit: Integer): string;
var
  I: Integer;
  A: AnsiString;
begin
  I := 0;
  while (I < Limit) and (PByte(NativeUInt(Data) + NativeUInt(I))^ <> 0) do Inc(I);
  SetString(A, PAnsiChar(Data), I);
  Result := string(A);
end;

constructor TCapstoneOracle.Create(const LibraryPath: string);
var
  Major, Minor: Integer;
  Path: string;
  Probe: TBytes;
  Decoded: TCapstoneDecoded;
begin
  inherited Create;
  try
    Path := ExpandFileName(LibraryPath);
    if not FileExists(Path) then raise Exception.Create('Capstone Win64 DLL not found: ' + Path);
    FLibrary := Winapi.Windows.LoadLibrary(PChar(Path));
    if FLibrary = 0 then RaiseLastOSError;
    @FOpen := GetProcAddress(FLibrary, 'cs_open');
    @FClose := GetProcAddress(FLibrary, 'cs_close');
    @FDisasm := GetProcAddress(FLibrary, 'cs_disasm');
    @FFree := GetProcAddress(FLibrary, 'cs_free');
    @FGetVersion := GetProcAddress(FLibrary, 'cs_version');
    if not Assigned(FOpen) or not Assigned(FClose) or not Assigned(FDisasm) or not Assigned(FFree) or not Assigned(FGetVersion) then
      raise Exception.Create('Required Capstone C API exports not found');
    Major := 0;
    Minor := 0;
    FGetVersion(@Major, @Minor);
    FVersion := IntToStr(Major) + '.' + IntToStr(Minor);
    if (Major <> 6) or (Minor <> 0) then raise Exception.Create('Capstone 6.0 required; cs_insn ABI differs across major versions');
    if FOpen(4, 4, FHandle32) <> 0 then raise Exception.Create('cs_open failed for x86-32');
    if FOpen(4, 8, FHandle64) <> 0 then raise Exception.Create('cs_open failed for x86-64');
    SetLength(Probe, 3);
    Probe[0] := $C5; Probe[1] := $F8; Probe[2] := $77;
    Decoded := Decode(Probe, $400000, True);
    if not Decoded.Valid or (Decoded.Size <> 3) or not SameText(Decoded.Mnemonic, 'vzeroupper') then
      raise Exception.Create('Capstone 6.0 ABI self-test failed');
  except
    raise;
  end;
end;

destructor TCapstoneOracle.Destroy;
begin
  if FHandle32 <> 0 then FClose(FHandle32);
  if FHandle64 <> 0 then FClose(FHandle64);
  if FLibrary <> 0 then FreeLibrary(FLibrary);
  inherited Destroy;
end;

function TCapstoneOracle.Decode(const Code: TBytes; Address: UInt64; Is32: Boolean): TCapstoneDecoded;
var
  Handle: NativeUInt;
  Item: Pointer;
  Count: NativeUInt;
  Raw: PByte;
begin
  Result := Default(TCapstoneDecoded);
  if Length(Code) = 0 then Exit;
  if Is32 then Handle := FHandle32 else Handle := FHandle64;
  Item := nil;
  Count := FDisasm(Handle, @Code[0], NativeUInt(Length(Code)), Address, 1, Item);
  if Count = 0 then Exit;
  if Item = nil then raise Exception.Create('cs_disasm returned a count without an instruction pointer');
  try
    Raw := PByte(Item);
    Result.Size := PWord(NativeUInt(Raw) + 24)^;
    Result.Mnemonic := LowerCase(ReadAscii(PByte(NativeUInt(Raw) + 50), 32));
    Result.Operands := ReadAscii(PByte(NativeUInt(Raw) + 82), 160);
    Result.Valid := (Result.Size >= 1) and (Result.Size <= 15) and (Result.Size <= Length(Code)) and (Result.Mnemonic <> '');
  finally
    FFree(Item, Count);
  end;
end;

end.
