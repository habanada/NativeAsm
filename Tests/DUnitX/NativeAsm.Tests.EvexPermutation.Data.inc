  Names: array[0..21] of string = ('vpermi2d', 'vpermi2q', 'vpermi2ps', 'vpermi2pd', 'vpermt2d', 'vpermt2q', 'vpermt2ps', 'vpermt2pd', 'vpermd', 'vpermq', 'vpermps', 'vpermpd', 'vpermilps', 'vpermilpd', 'vunpcklps', 'vunpcklpd', 'vunpckhps', 'vunpckhpd', 'vpunpckldq', 'vpunpcklqdq', 'vpunpckhdq', 'vpunpckhqdq');
  ElementBits: array[0..21] of Integer = (32, 64, 32, 64, 32, 64, 32, 64, 32, 64, 32, 64, 32, 64, 32, 64, 32, 64, 32, 64, 32, 64);
  FirstForms: array[0..21] of Integer = (867, 876, 885, 894, 903, 912, 921, 930, 939, 945, 951, 957, 963, 972, 981, 990, 999, 1008, 1017, 1026, 1035, 1044);
  MinWidths: array[0..21] of Integer = (0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
  Opcodes: array[0..21] of Byte = ($76, $76, $77, $77, $7E, $7E, $7F, $7F, $36, $36, $16, $16, $0C, $0D, $14, $14, $15, $15, $62, $6C, $6A, $6D);
  OpcodeMaps: array[0..21] of TDbOpcodeMapEx = (dbom2, dbom2, dbom2, dbom2, dbom2, dbom2, dbom2, dbom2, dbom2, dbom2, dbom2, dbom2, dbom2, dbom2, dbom1, dbom1, dbom1, dbom1, dbom1, dbom1, dbom1, dbom1);
  Prefixes: array[0..21] of TMandatoryPrefix = (mp66, mp66, mp66, mp66, mp66, mp66, mp66, mp66, mp66, mp66, mp66, mp66, mp66, mp66, mpNone, mp66, mpNone, mp66, mp66, mp66, mp66, mp66);
