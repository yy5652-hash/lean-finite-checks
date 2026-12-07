import B4Lean.Certificate

namespace B4.Certificates
set_option maxRecDepth 64000
set_option maxHeartbeats 0
set_option Elab.async false

private def patches31_000 : Patches := [
  (⟨⟨2031616,2097152⟩,⟨-524288,-393216⟩,⟨851968,917504⟩,⟨174762,349525⟩⟩, 1308)]
private def block31_000 : Block := ⟨patches31_000, by decide +kernel⟩

private def patches31_001 : Patches := [
  (⟨⟨2031616,2097152⟩,⟨-1179648,-1048576⟩,⟨917504,983040⟩,⟨174762,349525⟩⟩, 1539)]
private def block31_001 : Block := ⟨patches31_001, by decide +kernel⟩

private def patches31_002 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨-786432,-655360⟩,⟨655360,720896⟩,⟨349525,524288⟩⟩, 1283)]
private def block31_002 : Block := ⟨patches31_002, by decide +kernel⟩

private def patches31_003 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨-655360,-524288⟩,⟨983040,1048576⟩,⟨349525,524288⟩⟩, 1380)]
private def block31_003 : Block := ⟨patches31_003, by decide +kernel⟩

private def patches31_004 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-655360,-524288⟩,⟨786432,851968⟩,⟨524288,699051⟩⟩, 1283)]
private def block31_004 : Block := ⟨patches31_004, by decide +kernel⟩

private def patches31_005 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨-393216,-262144⟩,⟨655360,720896⟩,⟨174762,349525⟩⟩, 1379)]
private def block31_005 : Block := ⟨patches31_005, by decide +kernel⟩

private def patches31_006 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨-393216,-262144⟩,⟨720896,786432⟩,⟨174762,349525⟩⟩, 1379)]
private def block31_006 : Block := ⟨patches31_006, by decide +kernel⟩

private def patches31_007 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨-262144,-131072⟩,⟨524288,589824⟩,⟨174762,349525⟩⟩, 1291)]
private def block31_007 : Block := ⟨patches31_007, by decide +kernel⟩

private def patches31_008 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨-262144,-131072⟩,⟨589824,655360⟩,⟨174762,349525⟩⟩, 1379)]
private def block31_008 : Block := ⟨patches31_008, by decide +kernel⟩

private def patches31_009 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-131072,0⟩,⟨524288,589824⟩,⟨174762,349525⟩⟩, 1291)]
private def block31_009 : Block := ⟨patches31_009, by decide +kernel⟩

private def patches31_010 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-393216,-262144⟩,⟨655360,720896⟩,⟨349525,524288⟩⟩, 1291)]
private def block31_010 : Block := ⟨patches31_010, by decide +kernel⟩

private def patches31_011 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-262144,-131072⟩,⟨655360,720896⟩,⟨349525,524288⟩⟩, 1291)]
private def block31_011 : Block := ⟨patches31_011, by decide +kernel⟩

private def patches31_012 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨-393216,-262144⟩,⟨786432,851968⟩,⟨174762,349525⟩⟩, 1379)]
private def block31_012 : Block := ⟨patches31_012, by decide +kernel⟩

private def patches31_013 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨-393216,-262144⟩,⟨851968,917504⟩,⟨174762,349525⟩⟩, 1308)]
private def block31_013 : Block := ⟨patches31_013, by decide +kernel⟩

private def patches31_014 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨-393216,-262144⟩,⟨917504,983040⟩,⟨174762,349525⟩⟩, 1308)]
private def block31_014 : Block := ⟨patches31_014, by decide +kernel⟩

private def patches31_015 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨-262144,-131072⟩,⟨917504,983040⟩,⟨174762,349525⟩⟩, 1308)]
private def block31_015 : Block := ⟨patches31_015, by decide +kernel⟩

private def patches31_016 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨-262144,-131072⟩,⟨983040,1048576⟩,⟨174762,349525⟩⟩, 1308)]
private def block31_016 : Block := ⟨patches31_016, by decide +kernel⟩

private def patches31_017 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨-524288,-393216⟩,⟨983040,1048576⟩,⟨349525,524288⟩⟩, 1381)]
private def block31_017 : Block := ⟨patches31_017, by decide +kernel⟩

private def patches31_018 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-524288,-393216⟩,⟨786432,851968⟩,⟨524288,699051⟩⟩, 1283)]
private def block31_018 : Block := ⟨patches31_018, by decide +kernel⟩

private def patches31_019 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-393216,-262144⟩,⟨917504,983040⟩,⟨349525,524288⟩⟩, 1381)]
private def block31_019 : Block := ⟨patches31_019, by decide +kernel⟩

private def patches31_020 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-393216,-262144⟩,⟨983040,1048576⟩,⟨349525,524288⟩⟩, 1381)]
private def block31_020 : Block := ⟨patches31_020, by decide +kernel⟩

private def patches31_021 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-524288,-393216⟩,⟨917504,983040⟩,⟨524288,699051⟩⟩, 1301)]
private def block31_021 : Block := ⟨patches31_021, by decide +kernel⟩

private def patches31_022 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-524288,-393216⟩,⟨983040,1048576⟩,⟨524288,699051⟩⟩, 1287)]
private def block31_022 : Block := ⟨patches31_022, by decide +kernel⟩

private def patches31_023 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-131072,0⟩,⟨655360,720896⟩,⟨174762,349525⟩⟩, 1291)]
private def block31_023 : Block := ⟨patches31_023, by decide +kernel⟩

private def patches31_024 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-131072,0⟩,⟨655360,720896⟩,⟨349525,524288⟩⟩, 1291)]
private def block31_024 : Block := ⟨patches31_024, by decide +kernel⟩

private def patches31_025 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-393216,-262144⟩,⟨786432,851968⟩,⟨524288,699051⟩⟩, 1283)]
private def block31_025 : Block := ⟨patches31_025, by decide +kernel⟩

private def patches31_026 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-393216,-262144⟩,⟨851968,917504⟩,⟨524288,699051⟩⟩, 1287)]
private def block31_026 : Block := ⟨patches31_026, by decide +kernel⟩

private def patches31_027 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-393216,-262144⟩,⟨917504,983040⟩,⟨524288,699051⟩⟩, 1287)]
private def block31_027 : Block := ⟨patches31_027, by decide +kernel⟩

private def patches31_028 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-393216,-262144⟩,⟨983040,1048576⟩,⟨524288,699051⟩⟩, 1287)]
private def block31_028 : Block := ⟨patches31_028, by decide +kernel⟩

private def patches31_029 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-262144,-131072⟩,⟨786432,851968⟩,⟨524288,699051⟩⟩, 1283)]
private def block31_029 : Block := ⟨patches31_029, by decide +kernel⟩

private def patches31_030 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-262144,-131072⟩,⟨851968,917504⟩,⟨524288,699051⟩⟩, 1287)]
private def block31_030 : Block := ⟨patches31_030, by decide +kernel⟩

private def patches31_031 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-131072,0⟩,⟨786432,851968⟩,⟨524288,699051⟩⟩, 1283)]
private def block31_031 : Block := ⟨patches31_031, by decide +kernel⟩

private def patches31_032 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-131072,0⟩,⟨851968,917504⟩,⟨524288,699051⟩⟩, 1287)]
private def block31_032 : Block := ⟨patches31_032, by decide +kernel⟩

private def patches31_033 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-131072,0⟩,⟨917504,983040⟩,⟨524288,699051⟩⟩, 1287)]
private def block31_033 : Block := ⟨patches31_033, by decide +kernel⟩

private def patches31_034 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-917504,-786432⟩,⟨1048576,1114112⟩,⟨174762,349525⟩⟩, 1287)]
private def block31_034 : Block := ⟨patches31_034, by decide +kernel⟩

private def patches31_035 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨-917504,-786432⟩,⟨1114112,1179648⟩,⟨524288,699051⟩⟩, 1287)]
private def block31_035 : Block := ⟨patches31_035, by decide +kernel⟩

private def patches31_036 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-917504,-786432⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1283)]
private def block31_036 : Block := ⟨patches31_036, by decide +kernel⟩

private def patches31_037 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨-786432,-655360⟩,⟨1114112,1179648⟩,⟨349525,524288⟩⟩, 1500)]
private def block31_037 : Block := ⟨patches31_037, by decide +kernel⟩

private def patches31_038 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-655360,-524288⟩,⟨1114112,1179648⟩,⟨524288,699051⟩⟩, 1287)]
private def block31_038 : Block := ⟨patches31_038, by decide +kernel⟩

private def patches31_039 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-786432,-655360⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1283)]
private def block31_039 : Block := ⟨patches31_039, by decide +kernel⟩

private def patches31_040 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨-393216,-262144⟩,⟨1114112,1179648⟩,⟨174762,349525⟩⟩, 1372)]
private def block31_040 : Block := ⟨patches31_040, by decide +kernel⟩

private def patches31_041 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-262144,-131072⟩,⟨1114112,1179648⟩,⟨174762,349525⟩⟩, 1372)]
private def block31_041 : Block := ⟨patches31_041, by decide +kernel⟩

private def patches31_042 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨-524288,-393216⟩,⟨1048576,1114112⟩,⟨349525,524288⟩⟩, 1309)]
private def block31_042 : Block := ⟨patches31_042, by decide +kernel⟩

private def patches31_043 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨-524288,-393216⟩,⟨1114112,1179648⟩,⟨349525,524288⟩⟩, 1308)]
private def block31_043 : Block := ⟨patches31_043, by decide +kernel⟩

private def patches31_044 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-393216,-262144⟩,⟨1048576,1114112⟩,⟨349525,524288⟩⟩, 1380)]
private def block31_044 : Block := ⟨patches31_044, by decide +kernel⟩

private def patches31_045 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-393216,-262144⟩,⟨1114112,1179648⟩,⟨349525,524288⟩⟩, 1309)]
private def block31_045 : Block := ⟨patches31_045, by decide +kernel⟩

private def patches31_046 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-524288,-393216⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1287)]
private def block31_046 : Block := ⟨patches31_046, by decide +kernel⟩

private def patches31_047 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-524288,-393216⟩,⟨1114112,1179648⟩,⟨524288,699051⟩⟩, 1287)]
private def block31_047 : Block := ⟨patches31_047, by decide +kernel⟩

private def patches31_048 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-393216,-262144⟩,⟨1179648,1245184⟩,⟨349525,524288⟩⟩, 1404)]
private def block31_048 : Block := ⟨patches31_048, by decide +kernel⟩

private def patches31_049 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-393216,-262144⟩,⟨1245184,1310720⟩,⟨349525,524288⟩⟩, 1308)]
private def block31_049 : Block := ⟨patches31_049, by decide +kernel⟩

private def patches31_050 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-393216,-262144⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1287)]
private def block31_050 : Block := ⟨patches31_050, by decide +kernel⟩

private def patches31_051 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-393216,-262144⟩,⟨1114112,1179648⟩,⟨524288,699051⟩⟩, 1287)]
private def block31_051 : Block := ⟨patches31_051, by decide +kernel⟩

private def patches31_052 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-393216,-262144⟩,⟨1245184,1310720⟩,⟨524288,699051⟩⟩, 1381)]
private def block31_052 : Block := ⟨patches31_052, by decide +kernel⟩

private def patches31_053 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-393216,-262144⟩,⟨1376256,1441792⟩,⟨349525,524288⟩⟩, 1308)]
private def block31_053 : Block := ⟨patches31_053, by decide +kernel⟩

private def patches31_054 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-524288,-393216⟩,⟨1310720,1376256⟩,⟨524288,699051⟩⟩, 1381)]
private def block31_054 : Block := ⟨patches31_054, by decide +kernel⟩

private def patches31_055 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-524288,-393216⟩,⟨1376256,1441792⟩,⟨524288,699051⟩⟩, 1381)]
private def block31_055 : Block := ⟨patches31_055, by decide +kernel⟩

private def patches31_056 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-393216,-262144⟩,⟨1310720,1376256⟩,⟨524288,699051⟩⟩, 1381)]
private def block31_056 : Block := ⟨patches31_056, by decide +kernel⟩

private def patches31_057 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-393216,-262144⟩,⟨1376256,1441792⟩,⟨524288,699051⟩⟩, 1288)]
private def block31_057 : Block := ⟨patches31_057, by decide +kernel⟩

private def patches31_058 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-393216,-262144⟩,⟨1376256,1441792⟩,⟨524288,699051⟩⟩, 1309)]
private def block31_058 : Block := ⟨patches31_058, by decide +kernel⟩

private def patches31_059 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-393216,-262144⟩,⟨1507328,1572864⟩,⟨349525,524288⟩⟩, 1285)]
private def block31_059 : Block := ⟨patches31_059, by decide +kernel⟩

private def patches31_060 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-393216,-262144⟩,⟨1507328,1572864⟩,⟨524288,699051⟩⟩, 1374)]
private def block31_060 : Block := ⟨patches31_060, by decide +kernel⟩

private def patches31_061 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-262144,-131072⟩,⟨1376256,1441792⟩,⟨349525,524288⟩⟩, 1373)]
private def block31_061 : Block := ⟨patches31_061, by decide +kernel⟩

private def patches31_062 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-262144,-131072⟩,⟨1507328,1572864⟩,⟨349525,524288⟩⟩, 1285)]
private def block31_062 : Block := ⟨patches31_062, by decide +kernel⟩

private def patches31_063 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-524288,-393216⟩,⟨1638400,1703936⟩,⟨524288,699051⟩⟩, 1285)]
private def block31_063 : Block := ⟨patches31_063, by decide +kernel⟩

private def patches31_064 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-393216,-262144⟩,⟨1638400,1703936⟩,⟨174762,349525⟩⟩, 1290)]
private def block31_064 : Block := ⟨patches31_064, by decide +kernel⟩

private def patches31_065 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-524288,-393216⟩,⟨1769472,1835008⟩,⟨174762,349525⟩⟩, 1332)]
private def block31_065 : Block := ⟨patches31_065, by decide +kernel⟩

private def patches31_066 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-393216,-262144⟩,⟨1638400,1703936⟩,⟨349525,524288⟩⟩, 1325)]
private def block31_066 : Block := ⟨patches31_066, by decide +kernel⟩

private def patches31_067 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨-393216,-262144⟩,⟨1638400,1703936⟩,⟨349525,524288⟩⟩, 1325)]
private def block31_067 : Block := ⟨patches31_067, by decide +kernel⟩

private def patches31_068 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-524288,-393216⟩,⟨1638400,1703936⟩,⟨524288,699051⟩⟩, 1285)]
private def block31_068 : Block := ⟨patches31_068, by decide +kernel⟩

private def patches31_069 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-393216,-262144⟩,⟨1572864,1638400⟩,⟨524288,699051⟩⟩, 1373)]
private def block31_069 : Block := ⟨patches31_069, by decide +kernel⟩

private def patches31_070 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-393216,-262144⟩,⟨1638400,1703936⟩,⟨524288,699051⟩⟩, 1285)]
private def block31_070 : Block := ⟨patches31_070, by decide +kernel⟩

private def patches31_071 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨-393216,-262144⟩,⟨1638400,1703936⟩,⟨524288,699051⟩⟩, 1285)]
private def block31_071 : Block := ⟨patches31_071, by decide +kernel⟩

private def patches31_072 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-524288,-393216⟩,⟨1769472,1835008⟩,⟨524288,699051⟩⟩, 1325)]
private def block31_072 : Block := ⟨patches31_072, by decide +kernel⟩

private def patches31_073 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨-786432,-655360⟩,⟨655360,720896⟩,⟨174762,349525⟩⟩, 1539)]
private def block31_073 : Block := ⟨patches31_073, by decide +kernel⟩

private def patches31_074 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨-655360,-524288⟩,⟨655360,720896⟩,⟨174762,349525⟩⟩, 1547)]
private def block31_074 : Block := ⟨patches31_074, by decide +kernel⟩

private def patches31_075 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-524288,-393216⟩,⟨720896,786432⟩,⟨174762,349525⟩⟩, 1555)]
private def block31_075 : Block := ⟨patches31_075, by decide +kernel⟩

private def patches31_076 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨-393216,-262144⟩,⟨983040,1048576⟩,⟨174762,349525⟩⟩, 1540)]
private def block31_076 : Block := ⟨patches31_076, by decide +kernel⟩

private def patches31_077 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨-262144,-131072⟩,⟨851968,917504⟩,⟨174762,349525⟩⟩, 1564)]
private def block31_077 : Block := ⟨patches31_077, by decide +kernel⟩

private def patches31_078 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-131072,0⟩,⟨917504,983040⟩,⟨174762,349525⟩⟩, 1564)]
private def block31_078 : Block := ⟨patches31_078, by decide +kernel⟩

private def patches31_079 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-131072,0⟩,⟨983040,1048576⟩,⟨174762,349525⟩⟩, 1564)]
private def block31_079 : Block := ⟨patches31_079, by decide +kernel⟩

private def patches31_080 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-262144,-131072⟩,⟨917504,983040⟩,⟨349525,524288⟩⟩, 1636)]
private def block31_080 : Block := ⟨patches31_080, by decide +kernel⟩

private def patches31_081 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-262144,-131072⟩,⟨983040,1048576⟩,⟨349525,524288⟩⟩, 1636)]
private def block31_081 : Block := ⟨patches31_081, by decide +kernel⟩

private def patches31_082 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-262144,-131072⟩,⟨917504,983040⟩,⟨524288,699051⟩⟩, 1543)]
private def block31_082 : Block := ⟨patches31_082, by decide +kernel⟩

private def patches31_083 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-262144,-131072⟩,⟨983040,1048576⟩,⟨524288,699051⟩⟩, 1543)]
private def block31_083 : Block := ⟨patches31_083, by decide +kernel⟩

private def patches31_084 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-131072,0⟩,⟨983040,1048576⟩,⟨524288,699051⟩⟩, 1543)]
private def block31_084 : Block := ⟨patches31_084, by decide +kernel⟩

private def patches31_085 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-917504,-786432⟩,⟨1048576,1114112⟩,⟨349525,524288⟩⟩, 1539)]
private def block31_085 : Block := ⟨patches31_085, by decide +kernel⟩

private def patches31_086 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-917504,-786432⟩,⟨1179648,1245184⟩,⟨174762,349525⟩⟩, 1543)]
private def block31_086 : Block := ⟨patches31_086, by decide +kernel⟩

private def patches31_087 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-786432,-655360⟩,⟨1048576,1114112⟩,⟨174762,349525⟩⟩, 1636)]
private def block31_087 : Block := ⟨patches31_087, by decide +kernel⟩

private def patches31_088 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-786432,-655360⟩,⟨1179648,1245184⟩,⟨174762,349525⟩⟩, 1564)]
private def block31_088 : Block := ⟨patches31_088, by decide +kernel⟩

private def patches31_089 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-917504,-786432⟩,⟨1179648,1245184⟩,⟨349525,524288⟩⟩, 1543)]
private def block31_089 : Block := ⟨patches31_089, by decide +kernel⟩

private def patches31_090 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-917504,-786432⟩,⟨1179648,1245184⟩,⟨524288,699051⟩⟩, 1539)]
private def block31_090 : Block := ⟨patches31_090, by decide +kernel⟩

private def patches31_091 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-786432,-655360⟩,⟨1048576,1114112⟩,⟨349525,524288⟩⟩, 1543)]
private def block31_091 : Block := ⟨patches31_091, by decide +kernel⟩

private def patches31_092 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-655360,-524288⟩,⟨1048576,1114112⟩,⟨349525,524288⟩⟩, 1543)]
private def block31_092 : Block := ⟨patches31_092, by decide +kernel⟩

private def patches31_093 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-655360,-524288⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1539)]
private def block31_093 : Block := ⟨patches31_093, by decide +kernel⟩

private def patches31_094 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-786432,-655360⟩,⟨1179648,1245184⟩,⟨349525,524288⟩⟩, 1543)]
private def block31_094 : Block := ⟨patches31_094, by decide +kernel⟩

private def patches31_095 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-786432,-655360⟩,⟨1179648,1245184⟩,⟨524288,699051⟩⟩, 1539)]
private def block31_095 : Block := ⟨patches31_095, by decide +kernel⟩

private def patches31_096 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-262144,-131072⟩,⟨1245184,1310720⟩,⟨174762,349525⟩⟩, 1628)]
private def block31_096 : Block := ⟨patches31_096, by decide +kernel⟩

private def patches31_097 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-262144,-131072⟩,⟨1048576,1114112⟩,⟨349525,524288⟩⟩, 1636)]
private def block31_097 : Block := ⟨patches31_097, by decide +kernel⟩

private def patches31_098 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-262144,-131072⟩,⟨1114112,1179648⟩,⟨349525,524288⟩⟩, 1565)]
private def block31_098 : Block := ⟨patches31_098, by decide +kernel⟩

private def patches31_099 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-131072,0⟩,⟨1048576,1114112⟩,⟨349525,524288⟩⟩, 1565)]
private def block31_099 : Block := ⟨patches31_099, by decide +kernel⟩

private def patches31_100 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-131072,0⟩,⟨1114112,1179648⟩,⟨349525,524288⟩⟩, 1565)]
private def block31_100 : Block := ⟨patches31_100, by decide +kernel⟩

private def patches31_101 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-262144,-131072⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1543)]
private def block31_101 : Block := ⟨patches31_101, by decide +kernel⟩

private def patches31_102 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-262144,-131072⟩,⟨1114112,1179648⟩,⟨524288,699051⟩⟩, 1543)]
private def block31_102 : Block := ⟨patches31_102, by decide +kernel⟩

private def patches31_103 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-262144,-131072⟩,⟨1179648,1245184⟩,⟨349525,524288⟩⟩, 1660)]
private def block31_103 : Block := ⟨patches31_103, by decide +kernel⟩

private def patches31_104 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-262144,-131072⟩,⟨1245184,1310720⟩,⟨349525,524288⟩⟩, 1564)]
private def block31_104 : Block := ⟨patches31_104, by decide +kernel⟩

private def patches31_105 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-131072,0⟩,⟨1179648,1245184⟩,⟨349525,524288⟩⟩, 1564)]
private def block31_105 : Block := ⟨patches31_105, by decide +kernel⟩

private def patches31_106 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-131072,0⟩,⟨1245184,1310720⟩,⟨349525,524288⟩⟩, 1564)]
private def block31_106 : Block := ⟨patches31_106, by decide +kernel⟩

private def patches31_107 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-131072,0⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1638)]
private def block31_107 : Block := ⟨patches31_107, by decide +kernel⟩

private def patches31_108 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-131072,0⟩,⟨1114112,1179648⟩,⟨524288,699051⟩⟩, 1638)]
private def block31_108 : Block := ⟨patches31_108, by decide +kernel⟩

private def patches31_109 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-262144,-131072⟩,⟨1179648,1245184⟩,⟨524288,699051⟩⟩, 1637)]
private def block31_109 : Block := ⟨patches31_109, by decide +kernel⟩

private def patches31_110 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-262144,-131072⟩,⟨1245184,1310720⟩,⟨524288,699051⟩⟩, 1637)]
private def block31_110 : Block := ⟨patches31_110, by decide +kernel⟩

private def patches31_111 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-131072,0⟩,⟨1310720,1376256⟩,⟨174762,349525⟩⟩, 1628)]
private def block31_111 : Block := ⟨patches31_111, by decide +kernel⟩

private def patches31_112 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-131072,0⟩,⟨1376256,1441792⟩,⟨174762,349525⟩⟩, 1540)]
private def block31_112 : Block := ⟨patches31_112, by decide +kernel⟩

private def patches31_113 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-131072,0⟩,⟨1376256,1441792⟩,⟨174762,349525⟩⟩, 1572)]
private def block31_113 : Block := ⟨patches31_113, by decide +kernel⟩

private def patches31_114 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-262144,-131072⟩,⟨1507328,1572864⟩,⟨174762,349525⟩⟩, 1621)]
private def block31_114 : Block := ⟨patches31_114, by decide +kernel⟩

private def patches31_115 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-131072,0⟩,⟨1507328,1572864⟩,⟨174762,349525⟩⟩, 1540)]
private def block31_115 : Block := ⟨patches31_115, by decide +kernel⟩

private def patches31_116 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-131072,0⟩,⟨1310720,1376256⟩,⟨349525,524288⟩⟩, 1564)]
private def block31_116 : Block := ⟨patches31_116, by decide +kernel⟩

private def patches31_117 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-131072,0⟩,⟨1376256,1441792⟩,⟨349525,524288⟩⟩, 1564)]
private def block31_117 : Block := ⟨patches31_117, by decide +kernel⟩

private def patches31_118 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-131072,0⟩,⟨1376256,1441792⟩,⟨349525,524288⟩⟩, 1629)]
private def block31_118 : Block := ⟨patches31_118, by decide +kernel⟩

private def patches31_119 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-262144,-131072⟩,⟨1310720,1376256⟩,⟨524288,699051⟩⟩, 1637)]
private def block31_119 : Block := ⟨patches31_119, by decide +kernel⟩

private def patches31_120 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-262144,-131072⟩,⟨1376256,1441792⟩,⟨524288,699051⟩⟩, 1544)]
private def block31_120 : Block := ⟨patches31_120, by decide +kernel⟩

private def patches31_121 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-262144,-131072⟩,⟨1376256,1441792⟩,⟨524288,699051⟩⟩, 1565)]
private def block31_121 : Block := ⟨patches31_121, by decide +kernel⟩

private def patches31_122 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-262144,-131072⟩,⟨1441792,1507328⟩,⟨349525,524288⟩⟩, 1629)]
private def block31_122 : Block := ⟨patches31_122, by decide +kernel⟩

private def patches31_123 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-262144,-131072⟩,⟨1507328,1572864⟩,⟨349525,524288⟩⟩, 1541)]
private def block31_123 : Block := ⟨patches31_123, by decide +kernel⟩

private def patches31_124 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-786432,-655360⟩,⟨1638400,1703936⟩,⟨174762,349525⟩⟩, 1541)]
private def block31_124 : Block := ⟨patches31_124, by decide +kernel⟩

private def patches31_125 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-655360,-524288⟩,⟨1638400,1703936⟩,⟨174762,349525⟩⟩, 1541)]
private def block31_125 : Block := ⟨patches31_125, by decide +kernel⟩

private def patches31_126 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-786432,-655360⟩,⟨1638400,1703936⟩,⟨349525,524288⟩⟩, 1541)]
private def block31_126 : Block := ⟨patches31_126, by decide +kernel⟩

private def patches31_127 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-655360,-524288⟩,⟨1638400,1703936⟩,⟨349525,524288⟩⟩, 1541)]
private def block31_127 : Block := ⟨patches31_127, by decide +kernel⟩

private def patches31_128 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-786432,-655360⟩,⟨1638400,1703936⟩,⟨524288,699051⟩⟩, 1541)]
private def block31_128 : Block := ⟨patches31_128, by decide +kernel⟩

private def patches31_129 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-655360,-524288⟩,⟨1638400,1703936⟩,⟨524288,699051⟩⟩, 1541)]
private def block31_129 : Block := ⟨patches31_129, by decide +kernel⟩

private def patches31_130 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-524288,-393216⟩,⟨1638400,1703936⟩,⟨174762,349525⟩⟩, 1541)]
private def block31_130 : Block := ⟨patches31_130, by decide +kernel⟩

private def patches31_131 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-393216,-262144⟩,⟨1638400,1703936⟩,⟨174762,349525⟩⟩, 1541)]
private def block31_131 : Block := ⟨patches31_131, by decide +kernel⟩

private def patches31_132 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-524288,-393216⟩,⟨1638400,1703936⟩,⟨349525,524288⟩⟩, 1541)]
private def block31_132 : Block := ⟨patches31_132, by decide +kernel⟩

private def patches31_133 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-131072,0⟩,⟨1507328,1572864⟩,⟨349525,524288⟩⟩, 1572)]
private def block31_133 : Block := ⟨patches31_133, by decide +kernel⟩

private def patches31_134 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-262144,-131072⟩,⟨1507328,1572864⟩,⟨524288,699051⟩⟩, 1629)]
private def block31_134 : Block := ⟨patches31_134, by decide +kernel⟩

private def patches31_135 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨-131072,0⟩,⟨1507328,1572864⟩,⟨524288,699051⟩⟩, 1629)]
private def block31_135 : Block := ⟨patches31_135, by decide +kernel⟩

private def patches31_136 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-131072,0⟩,⟨1507328,1572864⟩,⟨524288,699051⟩⟩, 1629)]
private def block31_136 : Block := ⟨patches31_136, by decide +kernel⟩

private def patches31_137 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨-524288,-393216⟩,⟨1769472,1835008⟩,⟨174762,349525⟩⟩, 1541)]
private def block31_137 : Block := ⟨patches31_137, by decide +kernel⟩

private def patches31_138 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨-262144,-131072⟩,⟨1638400,1703936⟩,⟨174762,349525⟩⟩, 1546)]
private def block31_138 : Block := ⟨patches31_138, by decide +kernel⟩

private def patches31_139 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨-131072,0⟩,⟨1638400,1703936⟩,⟨174762,349525⟩⟩, 1546)]
private def block31_139 : Block := ⟨patches31_139, by decide +kernel⟩

private def patches31_140 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨-524288,-393216⟩,⟨1769472,1835008⟩,⟨349525,524288⟩⟩, 1541)]
private def block31_140 : Block := ⟨patches31_140, by decide +kernel⟩

private def patches31_141 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-262144,-131072⟩,⟨1638400,1703936⟩,⟨349525,524288⟩⟩, 1581)]
private def block31_141 : Block := ⟨patches31_141, by decide +kernel⟩

private def patches31_142 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-131072,0⟩,⟨1638400,1703936⟩,⟨349525,524288⟩⟩, 1581)]
private def block31_142 : Block := ⟨patches31_142, by decide +kernel⟩

private def patches31_143 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨-131072,0⟩,⟨1638400,1703936⟩,⟨349525,524288⟩⟩, 1581)]
private def block31_143 : Block := ⟨patches31_143, by decide +kernel⟩

private def patches31_144 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-262144,-131072⟩,⟨1376256,1441792⟩,⟨174762,349525⟩⟩, 1796)]
private def block31_144 : Block := ⟨patches31_144, by decide +kernel⟩

private def patches31_145 : Patches := [
  (⟨⟨2031616,2097152⟩,⟨917504,1048576⟩,⟨524288,589824⟩,⟨174762,349525⟩⟩, 1291)]
private def block31_145 : Block := ⟨patches31_145, by decide +kernel⟩

private def patches31_146 : Patches := [
  (⟨⟨2031616,2097152⟩,⟨1310720,1441792⟩,⟨786432,851968⟩,⟨349525,524288⟩⟩, 1283)]
private def block31_146 : Block := ⟨patches31_146, by decide +kernel⟩

private def patches31_147 : Patches := [
  (⟨⟨2031616,2097152⟩,⟨393216,524288⟩,⟨524288,589824⟩,⟨174762,349525⟩⟩, 1547)]
private def block31_147 : Block := ⟨patches31_147, by decide +kernel⟩

private def patches31_148 : Patches := [
  (⟨⟨2031616,2097152⟩,⟨262144,393216⟩,⟨655360,720896⟩,⟨174762,349525⟩⟩, 1555)]
private def block31_148 : Block := ⟨patches31_148, by decide +kernel⟩

private def patches31_149 : Patches := [
  (⟨⟨2031616,2097152⟩,⟨262144,393216⟩,⟨720896,786432⟩,⟨174762,349525⟩⟩, 1635)]
private def block31_149 : Block := ⟨patches31_149, by decide +kernel⟩

private def patches31_150 : Patches := [
  (⟨⟨2031616,2097152⟩,⟨262144,393216⟩,⟨786432,851968⟩,⟨174762,349525⟩⟩, 1564)]
private def block31_150 : Block := ⟨patches31_150, by decide +kernel⟩

private def patches31_151 : Patches := [
  (⟨⟨2031616,2097152⟩,⟨262144,393216⟩,⟨851968,917504⟩,⟨174762,349525⟩⟩, 1540)]
private def block31_151 : Block := ⟨patches31_151, by decide +kernel⟩

private def patches31_152 : Patches := [
  (⟨⟨1900544,1966080⟩,⟨655360,786432⟩,⟨655360,720896⟩,⟨174762,349525⟩⟩, 1547)]
private def block31_152 : Block := ⟨patches31_152, by decide +kernel⟩

private def patches31_153 : Patches := [
  (⟨⟨1900544,1966080⟩,⟨786432,917504⟩,⟨524288,589824⟩,⟨174762,349525⟩⟩, 1547)]
private def block31_153 : Block := ⟨patches31_153, by decide +kernel⟩

private def patches31_154 : Patches := [
  (⟨⟨1900544,1966080⟩,⟨917504,1048576⟩,⟨524288,589824⟩,⟨174762,349525⟩⟩, 1547)]
private def block31_154 : Block := ⟨patches31_154, by decide +kernel⟩

def part31 : List Block := [block31_000, block31_001, block31_002, block31_003, block31_004, block31_005, block31_006, block31_007, block31_008, block31_009, block31_010, block31_011, block31_012, block31_013, block31_014, block31_015, block31_016, block31_017, block31_018, block31_019, block31_020, block31_021, block31_022, block31_023, block31_024, block31_025, block31_026, block31_027, block31_028, block31_029, block31_030, block31_031, block31_032, block31_033, block31_034, block31_035, block31_036, block31_037, block31_038, block31_039, block31_040, block31_041, block31_042, block31_043, block31_044, block31_045, block31_046, block31_047, block31_048, block31_049, block31_050, block31_051, block31_052, block31_053, block31_054, block31_055, block31_056, block31_057, block31_058, block31_059, block31_060, block31_061, block31_062, block31_063, block31_064, block31_065, block31_066, block31_067, block31_068, block31_069, block31_070, block31_071, block31_072, block31_073, block31_074, block31_075, block31_076, block31_077, block31_078, block31_079, block31_080, block31_081, block31_082, block31_083, block31_084, block31_085, block31_086, block31_087, block31_088, block31_089, block31_090, block31_091, block31_092, block31_093, block31_094, block31_095, block31_096, block31_097, block31_098, block31_099, block31_100, block31_101, block31_102, block31_103, block31_104, block31_105, block31_106, block31_107, block31_108, block31_109, block31_110, block31_111, block31_112, block31_113, block31_114, block31_115, block31_116, block31_117, block31_118, block31_119, block31_120, block31_121, block31_122, block31_123, block31_124, block31_125, block31_126, block31_127, block31_128, block31_129, block31_130, block31_131, block31_132, block31_133, block31_134, block31_135, block31_136, block31_137, block31_138, block31_139, block31_140, block31_141, block31_142, block31_143, block31_144, block31_145, block31_146, block31_147, block31_148, block31_149, block31_150, block31_151, block31_152, block31_153, block31_154]
end B4.Certificates
