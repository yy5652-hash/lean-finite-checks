import B4Lean.Certificate

namespace B4.Certificates
set_option maxRecDepth 64000
set_option maxHeartbeats 0
set_option Elab.async false

private def patches24_000 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-524288,-393216⟩,⟨1179648,1310720⟩,⟨524288,699051⟩⟩, 1287)]
private def block24_000 : Block := ⟨patches24_000, by decide +kernel⟩

private def patches24_001 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-524288,-393216⟩,⟨1179648,1310720⟩,⟨524288,699051⟩⟩, 1382)]
private def block24_001 : Block := ⟨patches24_001, by decide +kernel⟩

private def patches24_002 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-262144,-131072⟩,⟨1048576,1179648⟩,⟨349525,524288⟩⟩, 1309)]
private def block24_002 : Block := ⟨patches24_002, by decide +kernel⟩

private def patches24_003 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-131072,0⟩,⟨1048576,1179648⟩,⟨349525,524288⟩⟩, 1543)]
private def block24_003 : Block := ⟨patches24_003, by decide +kernel⟩

private def patches24_004 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-131072,0⟩,⟨1048576,1179648⟩,⟨349525,524288⟩⟩, 1636)]
private def block24_004 : Block := ⟨patches24_004, by decide +kernel⟩

private def patches24_005 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-393216,-262144⟩,⟨1310720,1441792⟩,⟨174762,349525⟩⟩, 1797)]
private def block24_005 : Block := ⟨patches24_005, by decide +kernel⟩

private def patches24_006 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-524288,-393216⟩,⟨1310720,1441792⟩,⟨349525,524288⟩⟩, 1308)]
private def block24_006 : Block := ⟨patches24_006, by decide +kernel⟩

private def patches24_007 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-393216,-262144⟩,⟨1179648,1310720⟩,⟨524288,699051⟩⟩, 1382)]
private def block24_007 : Block := ⟨patches24_007, by decide +kernel⟩

private def patches24_008 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-262144,-131072⟩,⟨1048576,1179648⟩,⟨524288,699051⟩⟩, 1543)]
private def block24_008 : Block := ⟨patches24_008, by decide +kernel⟩

private def patches24_009 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-131072,0⟩,⟨1048576,1179648⟩,⟨524288,699051⟩⟩, 1543)]
private def block24_009 : Block := ⟨patches24_009, by decide +kernel⟩

private def patches24_010 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-131072,0⟩,⟨1048576,1179648⟩,⟨524288,699051⟩⟩, 1543)]
private def block24_010 : Block := ⟨patches24_010, by decide +kernel⟩

private def patches24_011 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-131072,0⟩,⟨1179648,1310720⟩,⟨349525,524288⟩⟩, 1660)]
private def block24_011 : Block := ⟨patches24_011, by decide +kernel⟩

private def patches24_012 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-262144,-131072⟩,⟨1179648,1310720⟩,⟨524288,699051⟩⟩, 1543)]
private def block24_012 : Block := ⟨patches24_012, by decide +kernel⟩

private def patches24_013 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-262144,-131072⟩,⟨1179648,1310720⟩,⟨524288,699051⟩⟩, 1638)]
private def block24_013 : Block := ⟨patches24_013, by decide +kernel⟩

private def patches24_014 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-131072,0⟩,⟨1179648,1310720⟩,⟨524288,699051⟩⟩, 1638)]
private def block24_014 : Block := ⟨patches24_014, by decide +kernel⟩

private def patches24_015 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-262144,-131072⟩,⟨1441792,1572864⟩,⟨174762,349525⟩⟩, 1541)]
private def block24_015 : Block := ⟨patches24_015, by decide +kernel⟩

private def patches24_016 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-393216,-262144⟩,⟨1310720,1441792⟩,⟨524288,699051⟩⟩, 1381)]
private def block24_016 : Block := ⟨patches24_016, by decide +kernel⟩

private def patches24_017 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-393216,-262144⟩,⟨1441792,1572864⟩,⟨349525,524288⟩⟩, 1373)]
private def block24_017 : Block := ⟨patches24_017, by decide +kernel⟩

private def patches24_018 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-524288,-393216⟩,⟨1441792,1572864⟩,⟨524288,699051⟩⟩, 1309)]
private def block24_018 : Block := ⟨patches24_018, by decide +kernel⟩

private def patches24_019 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-393216,-262144⟩,⟨1441792,1572864⟩,⟨524288,699051⟩⟩, 1404)]
private def block24_019 : Block := ⟨patches24_019, by decide +kernel⟩

private def patches24_020 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-262144,-131072⟩,⟨1310720,1441792⟩,⟨349525,524288⟩⟩, 1564)]
private def block24_020 : Block := ⟨patches24_020, by decide +kernel⟩

private def patches24_021 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-131072,0⟩,⟨1310720,1441792⟩,⟨349525,524288⟩⟩, 1564)]
private def block24_021 : Block := ⟨patches24_021, by decide +kernel⟩

private def patches24_022 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-262144,-131072⟩,⟨1310720,1441792⟩,⟨524288,699051⟩⟩, 1543)]
private def block24_022 : Block := ⟨patches24_022, by decide +kernel⟩

private def patches24_023 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-262144,-131072⟩,⟨1310720,1441792⟩,⟨524288,699051⟩⟩, 1637)]
private def block24_023 : Block := ⟨patches24_023, by decide +kernel⟩

private def patches24_024 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-131072,0⟩,⟨1310720,1441792⟩,⟨524288,699051⟩⟩, 1544)]
private def block24_024 : Block := ⟨patches24_024, by decide +kernel⟩

private def patches24_025 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-131072,0⟩,⟨1310720,1441792⟩,⟨524288,699051⟩⟩, 1565)]
private def block24_025 : Block := ⟨patches24_025, by decide +kernel⟩

private def patches24_026 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-131072,0⟩,⟨1441792,1572864⟩,⟨349525,524288⟩⟩, 1541)]
private def block24_026 : Block := ⟨patches24_026, by decide +kernel⟩

private def patches24_027 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-131072,0⟩,⟨1441792,1572864⟩,⟨349525,524288⟩⟩, 1541)]
private def block24_027 : Block := ⟨patches24_027, by decide +kernel⟩

private def patches24_028 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-262144,-131072⟩,⟨1441792,1572864⟩,⟨524288,699051⟩⟩, 1544)]
private def block24_028 : Block := ⟨patches24_028, by decide +kernel⟩

private def patches24_029 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-262144,-131072⟩,⟨1441792,1572864⟩,⟨524288,699051⟩⟩, 1565)]
private def block24_029 : Block := ⟨patches24_029, by decide +kernel⟩

private def patches24_030 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-393216,-262144⟩,⟨1572864,1703936⟩,⟨349525,524288⟩⟩, 1316)]
private def block24_030 : Block := ⟨patches24_030, by decide +kernel⟩

private def patches24_031 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-131072,0⟩,⟨1441792,1572864⟩,⟨524288,699051⟩⟩, 1630)]
private def block24_031 : Block := ⟨patches24_031, by decide +kernel⟩

private def patches24_032 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-655360,-524288⟩,⟨1703936,1835008⟩,⟨174762,349525⟩⟩, 1541)]
private def block24_032 : Block := ⟨patches24_032, by decide +kernel⟩

private def patches24_033 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-655360,-524288⟩,⟨1703936,1835008⟩,⟨349525,524288⟩⟩, 1541)]
private def block24_033 : Block := ⟨patches24_033, by decide +kernel⟩

private def patches24_034 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-655360,-524288⟩,⟨1703936,1835008⟩,⟨524288,699051⟩⟩, 1541)]
private def block24_034 : Block := ⟨patches24_034, by decide +kernel⟩

private def patches24_035 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-524288,-393216⟩,⟨1703936,1835008⟩,⟨174762,349525⟩⟩, 1541)]
private def block24_035 : Block := ⟨patches24_035, by decide +kernel⟩

private def patches24_036 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-393216,-262144⟩,⟨1703936,1835008⟩,⟨174762,349525⟩⟩, 1541)]
private def block24_036 : Block := ⟨patches24_036, by decide +kernel⟩

private def patches24_037 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨-393216,-262144⟩,⟨1703936,1835008⟩,⟨174762,349525⟩⟩, 1333)]
private def block24_037 : Block := ⟨patches24_037, by decide +kernel⟩

private def patches24_038 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-393216,-262144⟩,⟨1703936,1835008⟩,⟨174762,349525⟩⟩, 1333)]
private def block24_038 : Block := ⟨patches24_038, by decide +kernel⟩

private def patches24_039 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-262144,-131072⟩,⟨1572864,1703936⟩,⟨174762,349525⟩⟩, 1580)]
private def block24_039 : Block := ⟨patches24_039, by decide +kernel⟩

private def patches24_040 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-131072,0⟩,⟨1572864,1703936⟩,⟨174762,349525⟩⟩, 1580)]
private def block24_040 : Block := ⟨patches24_040, by decide +kernel⟩

private def patches24_041 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-524288,-393216⟩,⟨1703936,1835008⟩,⟨349525,524288⟩⟩, 1541)]
private def block24_041 : Block := ⟨patches24_041, by decide +kernel⟩

private def patches24_042 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-524288,-393216⟩,⟨1703936,1835008⟩,⟨524288,699051⟩⟩, 1285)]
private def block24_042 : Block := ⟨patches24_042, by decide +kernel⟩

private def patches24_043 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨-524288,-393216⟩,⟨1703936,1835008⟩,⟨524288,699051⟩⟩, 1366)]
private def block24_043 : Block := ⟨patches24_043, by decide +kernel⟩

private def patches24_044 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-393216,-262144⟩,⟨1703936,1835008⟩,⟨349525,524288⟩⟩, 1324)]
private def block24_044 : Block := ⟨patches24_044, by decide +kernel⟩

private def patches24_045 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-393216,-262144⟩,⟨1703936,1835008⟩,⟨524288,699051⟩⟩, 1365)]
private def block24_045 : Block := ⟨patches24_045, by decide +kernel⟩

private def patches24_046 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-262144,-131072⟩,⟨1572864,1703936⟩,⟨349525,524288⟩⟩, 1621)]
private def block24_046 : Block := ⟨patches24_046, by decide +kernel⟩

private def patches24_047 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨-262144,-131072⟩,⟨1572864,1703936⟩,⟨349525,524288⟩⟩, 1621)]
private def block24_047 : Block := ⟨patches24_047, by decide +kernel⟩

private def patches24_048 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-262144,-131072⟩,⟨1572864,1703936⟩,⟨524288,699051⟩⟩, 1285)]
private def block24_048 : Block := ⟨patches24_048, by decide +kernel⟩

private def patches24_049 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨-262144,-131072⟩,⟨1572864,1703936⟩,⟨524288,699051⟩⟩, 1541)]
private def block24_049 : Block := ⟨patches24_049, by decide +kernel⟩

private def patches24_050 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-262144,-131072⟩,⟨1572864,1703936⟩,⟨524288,699051⟩⟩, 1541)]
private def block24_050 : Block := ⟨patches24_050, by decide +kernel⟩

private def patches24_051 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-131072,0⟩,⟨1572864,1703936⟩,⟨524288,699051⟩⟩, 1541)]
private def block24_051 : Block := ⟨patches24_051, by decide +kernel⟩

private def patches24_052 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨-131072,0⟩,⟨1572864,1703936⟩,⟨524288,699051⟩⟩, 1541)]
private def block24_052 : Block := ⟨patches24_052, by decide +kernel⟩

private def patches24_053 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-262144,-131072⟩,⟨1703936,1835008⟩,⟨349525,524288⟩⟩, 1580)]
private def block24_053 : Block := ⟨patches24_053, by decide +kernel⟩

private def patches24_054 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨-262144,-131072⟩,⟨1703936,1835008⟩,⟨349525,524288⟩⟩, 1580)]
private def block24_054 : Block := ⟨patches24_054, by decide +kernel⟩

private def patches24_055 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-524288,-393216⟩,⟨1835008,1966080⟩,⟨174762,349525⟩⟩, 1541)]
private def block24_055 : Block := ⟨patches24_055, by decide +kernel⟩

private def patches24_056 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-524288,-393216⟩,⟨1835008,1966080⟩,⟨524288,699051⟩⟩, 1540)]
private def block24_056 : Block := ⟨patches24_056, by decide +kernel⟩

private def patches24_057 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨-131072,0⟩,⟨1703936,1835008⟩,⟨174762,349525⟩⟩, 1588)]
private def block24_057 : Block := ⟨patches24_057, by decide +kernel⟩

private def patches24_058 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨-131072,0⟩,⟨1703936,1835008⟩,⟨349525,524288⟩⟩, 1546)]
private def block24_058 : Block := ⟨patches24_058, by decide +kernel⟩

private def patches24_059 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨-262144,-131072⟩,⟨1835008,1966080⟩,⟨174762,349525⟩⟩, 1588)]
private def block24_059 : Block := ⟨patches24_059, by decide +kernel⟩

private def patches24_060 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨393216,524288⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1547)]
private def block24_060 : Block := ⟨patches24_060, by decide +kernel⟩

private def patches24_061 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨262144,393216⟩,⟨655360,786432⟩,⟨174762,349525⟩⟩, 1547)]
private def block24_061 : Block := ⟨patches24_061, by decide +kernel⟩

private def patches24_062 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨393216,524288⟩,⟨655360,786432⟩,⟨174762,349525⟩⟩, 1555)]
private def block24_062 : Block := ⟨patches24_062, by decide +kernel⟩

private def patches24_063 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨262144,393216⟩,⟨786432,917504⟩,⟨174762,349525⟩⟩, 1284)]
private def block24_063 : Block := ⟨patches24_063, by decide +kernel⟩

private def patches24_064 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨393216,524288⟩,⟨786432,917504⟩,⟨174762,349525⟩⟩, 1635)]
private def block24_064 : Block := ⟨patches24_064, by decide +kernel⟩

private def patches24_065 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨655360,786432⟩,⟨655360,786432⟩,⟨174762,349525⟩⟩, 1547)]
private def block24_065 : Block := ⟨patches24_065, by decide +kernel⟩

private def patches24_066 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨524288,655360⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1547)]
private def block24_066 : Block := ⟨patches24_066, by decide +kernel⟩

private def patches24_067 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨786432,917504⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1547)]
private def block24_067 : Block := ⟨patches24_067, by decide +kernel⟩

private def patches24_068 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨917504,1048576⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1547)]
private def block24_068 : Block := ⟨patches24_068, by decide +kernel⟩

private def patches24_069 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨786432,917504⟩,⟨655360,786432⟩,⟨174762,349525⟩⟩, 1547)]
private def block24_069 : Block := ⟨patches24_069, by decide +kernel⟩

private def patches24_070 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨917504,1048576⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1547)]
private def block24_070 : Block := ⟨patches24_070, by decide +kernel⟩

private def patches24_071 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨655360,786432⟩,⟨655360,786432⟩,⟨349525,524288⟩⟩, 1547)]
private def block24_071 : Block := ⟨patches24_071, by decide +kernel⟩

private def patches24_072 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨786432,917504⟩,⟨655360,786432⟩,⟨349525,524288⟩⟩, 1547)]
private def block24_072 : Block := ⟨patches24_072, by decide +kernel⟩

private def patches24_073 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨524288,655360⟩,⟨917504,1048576⟩,⟨174762,349525⟩⟩, 1540)]
private def block24_073 : Block := ⟨patches24_073, by decide +kernel⟩

private def patches24_074 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨786432,917504⟩,⟨786432,917504⟩,⟨174762,349525⟩⟩, 1555)]
private def block24_074 : Block := ⟨patches24_074, by decide +kernel⟩

private def patches24_075 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨917504,1048576⟩,⟨786432,917504⟩,⟨174762,349525⟩⟩, 1891)]
private def block24_075 : Block := ⟨patches24_075, by decide +kernel⟩

private def patches24_076 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨524288,655360⟩,⟨786432,917504⟩,⟨349525,524288⟩⟩, 1543)]
private def block24_076 : Block := ⟨patches24_076, by decide +kernel⟩

private def patches24_077 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨524288,655360⟩,⟨917504,1048576⟩,⟨349525,524288⟩⟩, 1543)]
private def block24_077 : Block := ⟨patches24_077, by decide +kernel⟩

private def patches24_078 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨655360,786432⟩,⟨917504,1048576⟩,⟨349525,524288⟩⟩, 1555)]
private def block24_078 : Block := ⟨patches24_078, by decide +kernel⟩

private def patches24_079 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨917504,1048576⟩,⟨786432,917504⟩,⟨349525,524288⟩⟩, 1547)]
private def block24_079 : Block := ⟨patches24_079, by decide +kernel⟩

private def patches24_080 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨786432,917504⟩,⟨917504,1048576⟩,⟨524288,699051⟩⟩, 1539)]
private def block24_080 : Block := ⟨patches24_080, by decide +kernel⟩

private def patches24_081 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨917504,1048576⟩,⟨917504,1048576⟩,⟨524288,699051⟩⟩, 1539)]
private def block24_081 : Block := ⟨patches24_081, by decide +kernel⟩

private def patches24_082 : Patches := [
  (⟨⟨1703936,1769472⟩,⟨1179648,1310720⟩,⟨655360,786432⟩,⟨174762,349525⟩⟩, 1547)]
private def block24_082 : Block := ⟨patches24_082, by decide +kernel⟩

private def patches24_083 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨1441792,1572864⟩,⟨786432,917504⟩,⟨174762,349525⟩⟩, 1547)]
private def block24_083 : Block := ⟨patches24_083, by decide +kernel⟩

private def patches24_084 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨1048576,1179648⟩,⟨786432,917504⟩,⟨349525,524288⟩⟩, 1547)]
private def block24_084 : Block := ⟨patches24_084, by decide +kernel⟩

private def patches24_085 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨1048576,1179648⟩,⟨917504,1048576⟩,⟨524288,699051⟩⟩, 1539)]
private def block24_085 : Block := ⟨patches24_085, by decide +kernel⟩

private def patches24_086 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨1310720,1441792⟩,⟨786432,917504⟩,⟨349525,524288⟩⟩, 1539)]
private def block24_086 : Block := ⟨patches24_086, by decide +kernel⟩

private def patches24_087 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨1441792,1572864⟩,⟨917504,1048576⟩,⟨349525,524288⟩⟩, 1539)]
private def block24_087 : Block := ⟨patches24_087, by decide +kernel⟩

private def patches24_088 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨1703936,1835008⟩,⟨917504,1048576⟩,⟨174762,349525⟩⟩, 1539)]
private def block24_088 : Block := ⟨patches24_088, by decide +kernel⟩

private def patches24_089 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨0,131072⟩,⟨393216,524288⟩,⟨174762,349525⟩⟩, 779)]
private def block24_089 : Block := ⟨patches24_089, by decide +kernel⟩

private def patches24_090 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨0,131072⟩,⟨393216,524288⟩,⟨174762,349525⟩⟩, 267)]
private def block24_090 : Block := ⟨patches24_090, by decide +kernel⟩

private def patches24_091 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨131072,262144⟩,⟨393216,524288⟩,⟨174762,349525⟩⟩, 771)]
private def block24_091 : Block := ⟨patches24_091, by decide +kernel⟩

private def patches24_092 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨262144,393216⟩,⟨393216,524288⟩,⟨174762,349525⟩⟩, 267)]
private def block24_092 : Block := ⟨patches24_092, by decide +kernel⟩

private def patches24_093 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨393216,524288⟩,⟨393216,524288⟩,⟨174762,349525⟩⟩, 267)]
private def block24_093 : Block := ⟨patches24_093, by decide +kernel⟩

private def patches24_094 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨393216,524288⟩,⟨393216,524288⟩,⟨174762,349525⟩⟩, 267)]
private def block24_094 : Block := ⟨patches24_094, by decide +kernel⟩

private def patches24_095 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨0,131072⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1547)]
private def block24_095 : Block := ⟨patches24_095, by decide +kernel⟩

private def patches24_096 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨0,131072⟩,⟨655360,786432⟩,⟨174762,349525⟩⟩, 1555)]
private def block24_096 : Block := ⟨patches24_096, by decide +kernel⟩

private def patches24_097 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨0,131072⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1547)]
private def block24_097 : Block := ⟨patches24_097, by decide +kernel⟩

private def patches24_098 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨131072,262144⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1555)]
private def block24_098 : Block := ⟨patches24_098, by decide +kernel⟩

private def patches24_099 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨0,131072⟩,⟨655360,786432⟩,⟨349525,524288⟩⟩, 1547)]
private def block24_099 : Block := ⟨patches24_099, by decide +kernel⟩

private def patches24_100 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨262144,393216⟩,⟨655360,786432⟩,⟨349525,524288⟩⟩, 1547)]
private def block24_100 : Block := ⟨patches24_100, by decide +kernel⟩

private def patches24_101 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨393216,524288⟩,⟨655360,786432⟩,⟨349525,524288⟩⟩, 1547)]
private def block24_101 : Block := ⟨patches24_101, by decide +kernel⟩

private def patches24_102 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨393216,524288⟩,⟨655360,786432⟩,⟨524288,699051⟩⟩, 1539)]
private def block24_102 : Block := ⟨patches24_102, by decide +kernel⟩

private def patches24_103 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨393216,524288⟩,⟨655360,786432⟩,⟨524288,699051⟩⟩, 1539)]
private def block24_103 : Block := ⟨patches24_103, by decide +kernel⟩

private def patches24_104 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨0,131072⟩,⟨786432,917504⟩,⟨174762,349525⟩⟩, 1564)]
private def block24_104 : Block := ⟨patches24_104, by decide +kernel⟩

private def patches24_105 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨0,131072⟩,⟨917504,1048576⟩,⟨174762,349525⟩⟩, 1540)]
private def block24_105 : Block := ⟨patches24_105, by decide +kernel⟩

private def patches24_106 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨131072,262144⟩,⟨917504,1048576⟩,⟨174762,349525⟩⟩, 1540)]
private def block24_106 : Block := ⟨patches24_106, by decide +kernel⟩

private def patches24_107 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨0,131072⟩,⟨786432,917504⟩,⟨349525,524288⟩⟩, 1555)]
private def block24_107 : Block := ⟨patches24_107, by decide +kernel⟩

private def patches24_108 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨0,131072⟩,⟨917504,1048576⟩,⟨349525,524288⟩⟩, 1637)]
private def block24_108 : Block := ⟨patches24_108, by decide +kernel⟩

private def patches24_109 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨262144,393216⟩,⟨786432,917504⟩,⟨349525,524288⟩⟩, 1555)]
private def block24_109 : Block := ⟨patches24_109, by decide +kernel⟩

private def patches24_110 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨262144,393216⟩,⟨917504,1048576⟩,⟨349525,524288⟩⟩, 1555)]
private def block24_110 : Block := ⟨patches24_110, by decide +kernel⟩

private def patches24_111 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨262144,393216⟩,⟨786432,917504⟩,⟨524288,699051⟩⟩, 1539)]
private def block24_111 : Block := ⟨patches24_111, by decide +kernel⟩

private def patches24_112 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨262144,393216⟩,⟨917504,1048576⟩,⟨524288,699051⟩⟩, 1543)]
private def block24_112 : Block := ⟨patches24_112, by decide +kernel⟩

private def patches24_113 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨0,131072⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1291)]
private def block24_113 : Block := ⟨patches24_113, by decide +kernel⟩

private def patches24_114 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨393216,524288⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1547)]
private def block24_114 : Block := ⟨patches24_114, by decide +kernel⟩

private def patches24_115 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨393216,524288⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1283)]
private def block24_115 : Block := ⟨patches24_115, by decide +kernel⟩

private def patches24_116 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨0,131072⟩,⟨524288,655360⟩,⟨349525,524288⟩⟩, 1283)]
private def block24_116 : Block := ⟨patches24_116, by decide +kernel⟩

private def patches24_117 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨0,131072⟩,⟨524288,655360⟩,⟨349525,524288⟩⟩, 779)]
private def block24_117 : Block := ⟨patches24_117, by decide +kernel⟩

private def patches24_118 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨0,131072⟩,⟨655360,786432⟩,⟨349525,524288⟩⟩, 1543)]
private def block24_118 : Block := ⟨patches24_118, by decide +kernel⟩

private def patches24_119 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨131072,262144⟩,⟨655360,786432⟩,⟨349525,524288⟩⟩, 1547)]
private def block24_119 : Block := ⟨patches24_119, by decide +kernel⟩

private def patches24_120 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨262144,393216⟩,⟨655360,786432⟩,⟨349525,524288⟩⟩, 1547)]
private def block24_120 : Block := ⟨patches24_120, by decide +kernel⟩

private def patches24_121 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨262144,393216⟩,⟨524288,655360⟩,⟨349525,524288⟩⟩, 1283)]
private def block24_121 : Block := ⟨patches24_121, by decide +kernel⟩

private def patches24_122 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨262144,393216⟩,⟨655360,786432⟩,⟨349525,524288⟩⟩, 1299)]
private def block24_122 : Block := ⟨patches24_122, by decide +kernel⟩

private def patches24_123 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨393216,524288⟩,⟨655360,786432⟩,⟨349525,524288⟩⟩, 1547)]
private def block24_123 : Block := ⟨patches24_123, by decide +kernel⟩

private def patches24_124 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨0,131072⟩,⟨786432,917504⟩,⟨524288,699051⟩⟩, 1539)]
private def block24_124 : Block := ⟨patches24_124, by decide +kernel⟩

private def patches24_125 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨0,131072⟩,⟨786432,917504⟩,⟨524288,699051⟩⟩, 1539)]
private def block24_125 : Block := ⟨patches24_125, by decide +kernel⟩

private def patches24_126 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨0,131072⟩,⟨917504,1048576⟩,⟨524288,699051⟩⟩, 1543)]
private def block24_126 : Block := ⟨patches24_126, by decide +kernel⟩

private def patches24_127 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨0,131072⟩,⟨786432,917504⟩,⟨524288,699051⟩⟩, 1539)]
private def block24_127 : Block := ⟨patches24_127, by decide +kernel⟩

private def patches24_128 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨131072,262144⟩,⟨786432,917504⟩,⟨524288,699051⟩⟩, 1539)]
private def block24_128 : Block := ⟨patches24_128, by decide +kernel⟩

private def patches24_129 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨131072,262144⟩,⟨786432,917504⟩,⟨524288,699051⟩⟩, 1539)]
private def block24_129 : Block := ⟨patches24_129, by decide +kernel⟩

private def patches24_130 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨262144,393216⟩,⟨786432,917504⟩,⟨524288,699051⟩⟩, 1539)]
private def block24_130 : Block := ⟨patches24_130, by decide +kernel⟩

private def patches24_131 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨393216,524288⟩,⟨786432,917504⟩,⟨524288,699051⟩⟩, 1539)]
private def block24_131 : Block := ⟨patches24_131, by decide +kernel⟩

private def patches24_132 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨917504,1048576⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1547)]
private def block24_132 : Block := ⟨patches24_132, by decide +kernel⟩

private def patches24_133 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨917504,1048576⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1547)]
private def block24_133 : Block := ⟨patches24_133, by decide +kernel⟩

private def patches24_134 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨524288,655360⟩,⟨524288,655360⟩,⟨349525,524288⟩⟩, 1547)]
private def block24_134 : Block := ⟨patches24_134, by decide +kernel⟩

def part24 : List Block := [block24_000, block24_001, block24_002, block24_003, block24_004, block24_005, block24_006, block24_007, block24_008, block24_009, block24_010, block24_011, block24_012, block24_013, block24_014, block24_015, block24_016, block24_017, block24_018, block24_019, block24_020, block24_021, block24_022, block24_023, block24_024, block24_025, block24_026, block24_027, block24_028, block24_029, block24_030, block24_031, block24_032, block24_033, block24_034, block24_035, block24_036, block24_037, block24_038, block24_039, block24_040, block24_041, block24_042, block24_043, block24_044, block24_045, block24_046, block24_047, block24_048, block24_049, block24_050, block24_051, block24_052, block24_053, block24_054, block24_055, block24_056, block24_057, block24_058, block24_059, block24_060, block24_061, block24_062, block24_063, block24_064, block24_065, block24_066, block24_067, block24_068, block24_069, block24_070, block24_071, block24_072, block24_073, block24_074, block24_075, block24_076, block24_077, block24_078, block24_079, block24_080, block24_081, block24_082, block24_083, block24_084, block24_085, block24_086, block24_087, block24_088, block24_089, block24_090, block24_091, block24_092, block24_093, block24_094, block24_095, block24_096, block24_097, block24_098, block24_099, block24_100, block24_101, block24_102, block24_103, block24_104, block24_105, block24_106, block24_107, block24_108, block24_109, block24_110, block24_111, block24_112, block24_113, block24_114, block24_115, block24_116, block24_117, block24_118, block24_119, block24_120, block24_121, block24_122, block24_123, block24_124, block24_125, block24_126, block24_127, block24_128, block24_129, block24_130, block24_131, block24_132, block24_133, block24_134]
end B4.Certificates
