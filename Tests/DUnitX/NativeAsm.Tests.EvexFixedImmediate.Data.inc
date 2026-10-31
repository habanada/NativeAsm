  FixedImmediateNames: array[0..9] of string = ('vpslld', 'vpsllq', 'vpsrld', 'vpsrlq', 'vpsrad', 'vpsraq', 'vprold', 'vprolq', 'vprord', 'vprorq');
  FixedImmediateMnemonicIds: array[0..9] of Integer = (140, 141, 142, 143, 144, 145, 146, 147, 148, 149);
  FixedImmediateFirstForms: array[0..9] of Integer = (1170, 1179, 1188, 1197, 1206, 1215, 1224, 1233, 1242, 1251);
  FixedImmediateRegFields: array[0..9] of Integer = (6, 6, 2, 2, 4, 4, 1, 1, 0, 0);
  FixedImmediateElementBits: array[0..9] of Integer = (32, 64, 32, 64, 32, 64, 32, 64, 32, 64);
  FixedImmediateWidths: array[0..2] of TX86RegisterWidth = (xrw128, xrw256, xrw512);
  FixedImmediateLengths: array[0..2] of TDbVectorLength = (dbvl128, dbvl256, dbvl512);
  FixedImmediateSizes: array[0..2] of TX86MemorySize = (xms128, xms256, xms512);
