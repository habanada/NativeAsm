unit NativeAsm.Evex.Db.Generated;

{$ALIGN ON}
{$MINENUMSIZE 4}

interface

uses
  NativeAsm.Evex.Db,
  NativeAsm.InstructionDB,
  NativeAsm.X86.Model;

const
  CEvexDbSourceSha256 = '7fd5194226b6c611694829dbb137a15c96acadfec11d829202fbcf62c66ae4e3';
  CEvexMnemonicCount = 4;
  CEvexFormCount = 36;
  CEvexMnemonicNames: array[0..3] of string = (
    'vaddpd',
    'vaddps',
    'vpxord',
    'vpxorq'
  );
  CEvexMnemonicLookupOrder: array[0..3] of Word = (
    0, 1, 2, 3
  );
  CEvexMnemonicFormStart: array[0..3] of Word = (
    0, 9, 18, 27
  );
  CEvexMnemonicFormCount: array[0..3] of Byte = (
    9, 9, 9, 9
  );
  CEvexMnemonicFormIndices: array[0..35] of Word = (
    0, 1, 2, 12, 13, 14, 15, 16, 17, 3, 4, 5, 18, 19, 20, 21, 22, 23, 6, 7, 8, 24, 25, 26, 27, 28, 29, 9, 10, 11, 30, 31, 32, 33, 34, 35
  );
  CEvexForms: array[0..35] of TEvexDbForm = (
    (MnemonicIndex: 0; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl512; Opcode: $58; RmKind: ermRegister; RmSize: xmsUnspecified; TupleScale: 0; RequiresVL: False; SupportsEmbeddedRounding: True),
    (MnemonicIndex: 0; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl512; Opcode: $58; RmKind: ermMemory; RmSize: xms512; TupleScale: 64; RequiresVL: False; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 0; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl512; Opcode: $58; RmKind: ermBroadcast; RmSize: xms64; TupleScale: 8; RequiresVL: False; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 1; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VectorLength: dbvl512; Opcode: $58; RmKind: ermRegister; RmSize: xmsUnspecified; TupleScale: 0; RequiresVL: False; SupportsEmbeddedRounding: True),
    (MnemonicIndex: 1; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VectorLength: dbvl512; Opcode: $58; RmKind: ermMemory; RmSize: xms512; TupleScale: 64; RequiresVL: False; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 1; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VectorLength: dbvl512; Opcode: $58; RmKind: ermBroadcast; RmSize: xms32; TupleScale: 4; RequiresVL: False; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 2; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw0; VectorLength: dbvl512; Opcode: $EF; RmKind: ermRegister; RmSize: xmsUnspecified; TupleScale: 0; RequiresVL: False; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 2; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw0; VectorLength: dbvl512; Opcode: $EF; RmKind: ermMemory; RmSize: xms512; TupleScale: 64; RequiresVL: False; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 2; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw0; VectorLength: dbvl512; Opcode: $EF; RmKind: ermBroadcast; RmSize: xms32; TupleScale: 4; RequiresVL: False; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 3; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl512; Opcode: $EF; RmKind: ermRegister; RmSize: xmsUnspecified; TupleScale: 0; RequiresVL: False; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 3; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl512; Opcode: $EF; RmKind: ermMemory; RmSize: xms512; TupleScale: 64; RequiresVL: False; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 3; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl512; Opcode: $EF; RmKind: ermBroadcast; RmSize: xms64; TupleScale: 8; RequiresVL: False; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 0; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl128; Opcode: $58; RmKind: ermRegister; RmSize: xmsUnspecified; TupleScale: 0; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 0; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl128; Opcode: $58; RmKind: ermMemory; RmSize: xms128; TupleScale: 16; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 0; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl128; Opcode: $58; RmKind: ermBroadcast; RmSize: xms64; TupleScale: 8; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 0; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl256; Opcode: $58; RmKind: ermRegister; RmSize: xmsUnspecified; TupleScale: 0; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 0; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl256; Opcode: $58; RmKind: ermMemory; RmSize: xms256; TupleScale: 32; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 0; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl256; Opcode: $58; RmKind: ermBroadcast; RmSize: xms64; TupleScale: 8; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 1; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VectorLength: dbvl128; Opcode: $58; RmKind: ermRegister; RmSize: xmsUnspecified; TupleScale: 0; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 1; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VectorLength: dbvl128; Opcode: $58; RmKind: ermMemory; RmSize: xms128; TupleScale: 16; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 1; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VectorLength: dbvl128; Opcode: $58; RmKind: ermBroadcast; RmSize: xms32; TupleScale: 4; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 1; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VectorLength: dbvl256; Opcode: $58; RmKind: ermRegister; RmSize: xmsUnspecified; TupleScale: 0; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 1; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VectorLength: dbvl256; Opcode: $58; RmKind: ermMemory; RmSize: xms256; TupleScale: 32; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 1; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VectorLength: dbvl256; Opcode: $58; RmKind: ermBroadcast; RmSize: xms32; TupleScale: 4; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 2; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw0; VectorLength: dbvl128; Opcode: $EF; RmKind: ermRegister; RmSize: xmsUnspecified; TupleScale: 0; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 2; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw0; VectorLength: dbvl128; Opcode: $EF; RmKind: ermMemory; RmSize: xms128; TupleScale: 16; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 2; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw0; VectorLength: dbvl128; Opcode: $EF; RmKind: ermBroadcast; RmSize: xms32; TupleScale: 4; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 2; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw0; VectorLength: dbvl256; Opcode: $EF; RmKind: ermRegister; RmSize: xmsUnspecified; TupleScale: 0; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 2; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw0; VectorLength: dbvl256; Opcode: $EF; RmKind: ermMemory; RmSize: xms256; TupleScale: 32; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 2; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw0; VectorLength: dbvl256; Opcode: $EF; RmKind: ermBroadcast; RmSize: xms32; TupleScale: 4; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 3; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl128; Opcode: $EF; RmKind: ermRegister; RmSize: xmsUnspecified; TupleScale: 0; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 3; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl128; Opcode: $EF; RmKind: ermMemory; RmSize: xms128; TupleScale: 16; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 3; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl128; Opcode: $EF; RmKind: ermBroadcast; RmSize: xms64; TupleScale: 8; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 3; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl256; Opcode: $EF; RmKind: ermRegister; RmSize: xmsUnspecified; TupleScale: 0; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 3; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl256; Opcode: $EF; RmKind: ermMemory; RmSize: xms256; TupleScale: 32; RequiresVL: True; SupportsEmbeddedRounding: False),
    (MnemonicIndex: 3; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl256; Opcode: $EF; RmKind: ermBroadcast; RmSize: xms64; TupleScale: 8; RequiresVL: True; SupportsEmbeddedRounding: False)
  );
  CEvexFormSignatures: array[0..35] of string = (
    'vaddpd zmm, zmm, zmm',
    'vaddpd zmm, zmm, m512',
    'vaddpd zmm, zmm, m64bcst',
    'vaddps zmm, zmm, zmm',
    'vaddps zmm, zmm, m512',
    'vaddps zmm, zmm, m32bcst',
    'vpxord zmm, zmm, zmm',
    'vpxord zmm, zmm, m512',
    'vpxord zmm, zmm, m32bcst',
    'vpxorq zmm, zmm, zmm',
    'vpxorq zmm, zmm, m512',
    'vpxorq zmm, zmm, m64bcst',
    'vaddpd xmm, xmm, xmm',
    'vaddpd xmm, xmm, m128',
    'vaddpd xmm, xmm, m64bcst',
    'vaddpd ymm, ymm, ymm',
    'vaddpd ymm, ymm, m256',
    'vaddpd ymm, ymm, m64bcst',
    'vaddps xmm, xmm, xmm',
    'vaddps xmm, xmm, m128',
    'vaddps xmm, xmm, m32bcst',
    'vaddps ymm, ymm, ymm',
    'vaddps ymm, ymm, m256',
    'vaddps ymm, ymm, m32bcst',
    'vpxord xmm, xmm, xmm',
    'vpxord xmm, xmm, m128',
    'vpxord xmm, xmm, m32bcst',
    'vpxord ymm, ymm, ymm',
    'vpxord ymm, ymm, m256',
    'vpxord ymm, ymm, m32bcst',
    'vpxorq xmm, xmm, xmm',
    'vpxorq xmm, xmm, m128',
    'vpxorq xmm, xmm, m64bcst',
    'vpxorq ymm, ymm, ymm',
    'vpxorq ymm, ymm, m256',
    'vpxorq ymm, ymm, m64bcst'
  );

implementation

end.
