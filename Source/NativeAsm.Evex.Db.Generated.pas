unit NativeAsm.Evex.Db.Generated;

{$ALIGN ON}
{$MINENUMSIZE 4}

interface

uses
  NativeAsm.Evex.Db,
  NativeAsm.InstructionDB,
  NativeAsm.X86.Model;

const
  CEvexDbSourceSha256 = 'f1aafe2d323f52983749b960b6687db77007ecd5e6d1f8a8a609b71b082bcacd';
  CEvexMnemonicCount = 4;
  CEvexFormCount = 12;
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
    0, 3, 6, 9
  );
  CEvexMnemonicFormCount: array[0..3] of Byte = (
    3, 3, 3, 3
  );
  CEvexForms: array[0..11] of TEvexDbForm = (
    (MnemonicIndex: 0; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl512; Opcode: $58; RmKind: ermRegister; RmSize: xmsUnspecified; TupleScale: 0),
    (MnemonicIndex: 0; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl512; Opcode: $58; RmKind: ermMemory; RmSize: xms512; TupleScale: 64),
    (MnemonicIndex: 0; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl512; Opcode: $58; RmKind: ermBroadcast; RmSize: xms64; TupleScale: 8),
    (MnemonicIndex: 1; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VectorLength: dbvl512; Opcode: $58; RmKind: ermRegister; RmSize: xmsUnspecified; TupleScale: 0),
    (MnemonicIndex: 1; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VectorLength: dbvl512; Opcode: $58; RmKind: ermMemory; RmSize: xms512; TupleScale: 64),
    (MnemonicIndex: 1; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VectorLength: dbvl512; Opcode: $58; RmKind: ermBroadcast; RmSize: xms32; TupleScale: 4),
    (MnemonicIndex: 2; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw0; VectorLength: dbvl512; Opcode: $EF; RmKind: ermRegister; RmSize: xmsUnspecified; TupleScale: 0),
    (MnemonicIndex: 2; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw0; VectorLength: dbvl512; Opcode: $EF; RmKind: ermMemory; RmSize: xms512; TupleScale: 64),
    (MnemonicIndex: 2; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw0; VectorLength: dbvl512; Opcode: $EF; RmKind: ermBroadcast; RmSize: xms32; TupleScale: 4),
    (MnemonicIndex: 3; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl512; Opcode: $EF; RmKind: ermRegister; RmSize: xmsUnspecified; TupleScale: 0),
    (MnemonicIndex: 3; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl512; Opcode: $EF; RmKind: ermMemory; RmSize: xms512; TupleScale: 64),
    (MnemonicIndex: 3; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw1; VectorLength: dbvl512; Opcode: $EF; RmKind: ermBroadcast; RmSize: xms64; TupleScale: 8)
  );
  CEvexFormSignatures: array[0..11] of string = (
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
    'vpxorq zmm, zmm, m64bcst'
  );

implementation

end.
