unit NativeAsm.Opmask.Db.Generated;

interface

uses
  NativeAsm.InstructionDB,
  NativeAsm.Evex.Db,
  NativeAsm.Opmask.Db;

const
  COpmaskDbSourceSha256 = 'b4ba9215ace7ecf439d44da668727ae9541bf8ca05ca2bf61c55af2eccf49b49';
  COpmaskFormCount = 13;
  COpmaskMnemonicCount = 9;

  COpmaskMnemonicNames: array[0..8] of string = (
    'kandnw',
    'kandw',
    'kmovw',
    'knotw',
    'kortestw',
    'korw',
    'kunpckbw',
    'kxnorw',
    'kxorw'
  );

  COpmaskMnemonicLookupOrder: array[0..8] of Word = (
    0,
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8
  );

  COpmaskMnemonicFormStart: array[0..8] of Word = (
    0,
    1,
    2,
    7,
    8,
    9,
    10,
    11,
    12
  );

  COpmaskMnemonicFormCount: array[0..8] of Word = (
    1,
    1,
    5,
    1,
    1,
    1,
    1,
    1,
    1
  );

  COpmaskMnemonicFormIndices: array[0..12] of Word = (
    0,
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    11,
    12
  );

  COpmaskFormSignatures: array[0..12] of string = (
    'kandnw k, k, k',
    'kandw k, k, k',
    'kmovw k, k',
    'kmovw k, m16',
    'kmovw m16, k',
    'kmovw k, r32',
    'kmovw r32, k',
    'knotw k, k',
    'kortestw k, k',
    'korw k, k, k',
    'kunpckbw k, k, k',
    'kxnorw k, k, k',
    'kxorw k, k, k'
  );

  COpmaskForms: array[0..12] of TOpmaskDbForm = (
    (MnemonicIndex: 0; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VexL: True; Opcode: $42; OperandCount: 3; Operands: (ookMask, ookMask, ookMask); RegOperand: 0; RmOperand: 2; VvvvOperand: 1; WritesFlags: False),
    (MnemonicIndex: 1; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VexL: True; Opcode: $41; OperandCount: 3; Operands: (ookMask, ookMask, ookMask); RegOperand: 0; RmOperand: 2; VvvvOperand: 1; WritesFlags: False),
    (MnemonicIndex: 2; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VexL: False; Opcode: $90; OperandCount: 2; Operands: (ookMask, ookMask, ookNone); RegOperand: 0; RmOperand: 1; VvvvOperand: -1; WritesFlags: False),
    (MnemonicIndex: 2; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VexL: False; Opcode: $90; OperandCount: 2; Operands: (ookMask, ookMemory16, ookNone); RegOperand: 0; RmOperand: 1; VvvvOperand: -1; WritesFlags: False),
    (MnemonicIndex: 2; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VexL: False; Opcode: $91; OperandCount: 2; Operands: (ookMemory16, ookMask, ookNone); RegOperand: 1; RmOperand: 0; VvvvOperand: -1; WritesFlags: False),
    (MnemonicIndex: 2; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VexL: False; Opcode: $92; OperandCount: 2; Operands: (ookMask, ookGp32, ookNone); RegOperand: 0; RmOperand: 1; VvvvOperand: -1; WritesFlags: False),
    (MnemonicIndex: 2; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VexL: False; Opcode: $93; OperandCount: 2; Operands: (ookGp32, ookMask, ookNone); RegOperand: 0; RmOperand: 1; VvvvOperand: -1; WritesFlags: False),
    (MnemonicIndex: 3; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VexL: False; Opcode: $44; OperandCount: 2; Operands: (ookMask, ookMask, ookNone); RegOperand: 0; RmOperand: 1; VvvvOperand: -1; WritesFlags: False),
    (MnemonicIndex: 4; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VexL: False; Opcode: $98; OperandCount: 2; Operands: (ookMask, ookMask, ookNone); RegOperand: 0; RmOperand: 1; VvvvOperand: -1; WritesFlags: True),
    (MnemonicIndex: 5; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VexL: True; Opcode: $45; OperandCount: 3; Operands: (ookMask, ookMask, ookMask); RegOperand: 0; RmOperand: 2; VvvvOperand: 1; WritesFlags: False),
    (MnemonicIndex: 6; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mp66; W: dbw0; VexL: True; Opcode: $4B; OperandCount: 3; Operands: (ookMask, ookMask, ookMask); RegOperand: 0; RmOperand: 2; VvvvOperand: 1; WritesFlags: False),
    (MnemonicIndex: 7; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VexL: True; Opcode: $46; OperandCount: 3; Operands: (ookMask, ookMask, ookMask); RegOperand: 0; RmOperand: 2; VvvvOperand: 1; WritesFlags: False),
    (MnemonicIndex: 8; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: mpNone; W: dbw0; VexL: True; Opcode: $47; OperandCount: 3; Operands: (ookMask, ookMask, ookMask); RegOperand: 0; RmOperand: 2; VvvvOperand: 1; WritesFlags: False)
  );

implementation

end.
