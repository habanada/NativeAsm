  TupleNames: array[0..7] of string = ('vinsertf32x4', 'vinsertf64x4', 'vinserti32x4', 'vinserti64x4', 'vextractf32x4', 'vextractf64x4', 'vextracti32x4', 'vextracti64x4');
  TupleMnemonicIds: array[0..7] of Integer = (164, 165, 166, 167, 168, 169, 170, 171);
  TupleFirstForms: array[0..7] of Integer = (1386, 1390, 1392, 1396, 1398, 1402, 1404, 1408);
  TupleIsExtract: array[0..7] of Boolean = (False, False, False, False, True, True, True, True);
  TupleRmBits: array[0..7] of Integer = (128, 256, 128, 256, 128, 256, 128, 256);
  TupleWidthCounts: array[0..7] of Integer = (2, 1, 2, 1, 2, 1, 2, 1);
