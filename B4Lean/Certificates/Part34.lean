import B4Lean.Certificate

namespace B4.Certificates
set_option maxRecDepth 64000
set_option maxHeartbeats 0
set_option Elab.async false

private def patches34_000 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨1048576,1179648⟩,⟨917504,983040⟩,⟨524288,699051⟩⟩, 1539)]
private def block34_000 : Block := ⟨patches34_000, by decide +kernel⟩

private def patches34_001 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨1179648,1310720⟩,⟨917504,983040⟩,⟨524288,699051⟩⟩, 1539)]
private def block34_001 : Block := ⟨patches34_001, by decide +kernel⟩

private def patches34_002 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨1048576,1179648⟩,⟨917504,983040⟩,⟨349525,524288⟩⟩, 1543)]
private def block34_002 : Block := ⟨patches34_002, by decide +kernel⟩

private def patches34_003 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨1048576,1179648⟩,⟨917504,983040⟩,⟨524288,699051⟩⟩, 1539)]
private def block34_003 : Block := ⟨patches34_003, by decide +kernel⟩

private def patches34_004 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨1441792,1572864⟩,⟨917504,983040⟩,⟨349525,524288⟩⟩, 1539)]
private def block34_004 : Block := ⟨patches34_004, by decide +kernel⟩

private def patches34_005 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨1441792,1572864⟩,⟨917504,983040⟩,⟨349525,524288⟩⟩, 1539)]
private def block34_005 : Block := ⟨patches34_005, by decide +kernel⟩

private def patches34_006 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨1310720,1441792⟩,⟨917504,983040⟩,⟨349525,524288⟩⟩, 1547)]
private def block34_006 : Block := ⟨patches34_006, by decide +kernel⟩

private def patches34_007 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨1441792,1572864⟩,⟨917504,983040⟩,⟨349525,524288⟩⟩, 1539)]
private def block34_007 : Block := ⟨patches34_007, by decide +kernel⟩

private def patches34_008 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨1441792,1572864⟩,⟨917504,983040⟩,⟨349525,524288⟩⟩, 1539)]
private def block34_008 : Block := ⟨patches34_008, by decide +kernel⟩

private def patches34_009 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨1048576,1179648⟩,⟨983040,1048576⟩,⟨349525,524288⟩⟩, 1717)]
private def block34_009 : Block := ⟨patches34_009, by decide +kernel⟩

private def patches34_010 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨1572864,1703936⟩,⟨917504,983040⟩,⟨174762,349525⟩⟩, 1547)]
private def block34_010 : Block := ⟨patches34_010, by decide +kernel⟩

private def patches34_011 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨1703936,1835008⟩,⟨917504,983040⟩,⟨174762,349525⟩⟩, 1539)]
private def block34_011 : Block := ⟨patches34_011, by decide +kernel⟩

private def patches34_012 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨1572864,1703936⟩,⟨917504,983040⟩,⟨174762,349525⟩⟩, 1547)]
private def block34_012 : Block := ⟨patches34_012, by decide +kernel⟩

private def patches34_013 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨1703936,1835008⟩,⟨917504,983040⟩,⟨174762,349525⟩⟩, 1539)]
private def block34_013 : Block := ⟨patches34_013, by decide +kernel⟩

private def patches34_014 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨0,131072⟩,⟨1114112,1179648⟩,⟨174762,349525⟩⟩, 1628)]
private def block34_014 : Block := ⟨patches34_014, by decide +kernel⟩

private def patches34_015 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨0,131072⟩,⟨1245184,1310720⟩,⟨174762,349525⟩⟩, 1628)]
private def block34_015 : Block := ⟨patches34_015, by decide +kernel⟩

private def patches34_016 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨0,131072⟩,⟨1048576,1114112⟩,⟨349525,524288⟩⟩, 1565)]
private def block34_016 : Block := ⟨patches34_016, by decide +kernel⟩

private def patches34_017 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨0,131072⟩,⟨1114112,1179648⟩,⟨349525,524288⟩⟩, 1565)]
private def block34_017 : Block := ⟨patches34_017, by decide +kernel⟩

private def patches34_018 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨131072,262144⟩,⟨1048576,1114112⟩,⟨349525,524288⟩⟩, 1565)]
private def block34_018 : Block := ⟨patches34_018, by decide +kernel⟩

private def patches34_019 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨131072,262144⟩,⟨1114112,1179648⟩,⟨349525,524288⟩⟩, 1564)]
private def block34_019 : Block := ⟨patches34_019, by decide +kernel⟩

private def patches34_020 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨131072,262144⟩,⟨1179648,1245184⟩,⟨349525,524288⟩⟩, 1564)]
private def block34_020 : Block := ⟨patches34_020, by decide +kernel⟩

private def patches34_021 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨131072,262144⟩,⟨1245184,1310720⟩,⟨349525,524288⟩⟩, 1564)]
private def block34_021 : Block := ⟨patches34_021, by decide +kernel⟩

private def patches34_022 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨393216,524288⟩,⟨1114112,1179648⟩,⟨349525,524288⟩⟩, 1564)]
private def block34_022 : Block := ⟨patches34_022, by decide +kernel⟩

private def patches34_023 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨0,131072⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1638)]
private def block34_023 : Block := ⟨patches34_023, by decide +kernel⟩

private def patches34_024 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨0,131072⟩,⟨1114112,1179648⟩,⟨524288,699051⟩⟩, 1638)]
private def block34_024 : Block := ⟨patches34_024, by decide +kernel⟩

private def patches34_025 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨131072,262144⟩,⟨1114112,1179648⟩,⟨524288,699051⟩⟩, 1638)]
private def block34_025 : Block := ⟨patches34_025, by decide +kernel⟩

private def patches34_026 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨0,131072⟩,⟨1179648,1245184⟩,⟨349525,524288⟩⟩, 1564)]
private def block34_026 : Block := ⟨patches34_026, by decide +kernel⟩

private def patches34_027 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨0,131072⟩,⟨1245184,1310720⟩,⟨349525,524288⟩⟩, 1564)]
private def block34_027 : Block := ⟨patches34_027, by decide +kernel⟩

private def patches34_028 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨0,131072⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1638)]
private def block34_028 : Block := ⟨patches34_028, by decide +kernel⟩

private def patches34_029 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨0,131072⟩,⟨1376256,1441792⟩,⟨174762,349525⟩⟩, 1540)]
private def block34_029 : Block := ⟨patches34_029, by decide +kernel⟩

private def patches34_030 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨131072,262144⟩,⟨1376256,1441792⟩,⟨174762,349525⟩⟩, 1540)]
private def block34_030 : Block := ⟨patches34_030, by decide +kernel⟩

private def patches34_031 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨0,131072⟩,⟨1507328,1572864⟩,⟨174762,349525⟩⟩, 1540)]
private def block34_031 : Block := ⟨patches34_031, by decide +kernel⟩

private def patches34_032 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨131072,262144⟩,⟨1507328,1572864⟩,⟨174762,349525⟩⟩, 1540)]
private def block34_032 : Block := ⟨patches34_032, by decide +kernel⟩

private def patches34_033 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨0,131072⟩,⟨1376256,1441792⟩,⟨349525,524288⟩⟩, 1629)]
private def block34_033 : Block := ⟨patches34_033, by decide +kernel⟩

private def patches34_034 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨131072,262144⟩,⟨1376256,1441792⟩,⟨349525,524288⟩⟩, 1540)]
private def block34_034 : Block := ⟨patches34_034, by decide +kernel⟩

private def patches34_035 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨131072,262144⟩,⟨1376256,1441792⟩,⟨524288,699051⟩⟩, 1544)]
private def block34_035 : Block := ⟨patches34_035, by decide +kernel⟩

private def patches34_036 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨0,131072⟩,⟨1507328,1572864⟩,⟨349525,524288⟩⟩, 1541)]
private def block34_036 : Block := ⟨patches34_036, by decide +kernel⟩

private def patches34_037 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨131072,262144⟩,⟨1507328,1572864⟩,⟨349525,524288⟩⟩, 1540)]
private def block34_037 : Block := ⟨patches34_037, by decide +kernel⟩

private def patches34_038 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨131072,262144⟩,⟨1441792,1507328⟩,⟨524288,699051⟩⟩, 1660)]
private def block34_038 : Block := ⟨patches34_038, by decide +kernel⟩

private def patches34_039 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨131072,262144⟩,⟨1507328,1572864⟩,⟨524288,699051⟩⟩, 1540)]
private def block34_039 : Block := ⟨patches34_039, by decide +kernel⟩

private def patches34_040 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨131072,262144⟩,⟨1507328,1572864⟩,⟨524288,699051⟩⟩, 1629)]
private def block34_040 : Block := ⟨patches34_040, by decide +kernel⟩

private def patches34_041 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨262144,393216⟩,⟨1376256,1441792⟩,⟨524288,699051⟩⟩, 1544)]
private def block34_041 : Block := ⟨patches34_041, by decide +kernel⟩

private def patches34_042 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨262144,393216⟩,⟨1507328,1572864⟩,⟨524288,699051⟩⟩, 1630)]
private def block34_042 : Block := ⟨patches34_042, by decide +kernel⟩

private def patches34_043 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨524288,655360⟩,⟨1114112,1179648⟩,⟨174762,349525⟩⟩, 1628)]
private def block34_043 : Block := ⟨patches34_043, by decide +kernel⟩

private def patches34_044 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨524288,655360⟩,⟨1114112,1179648⟩,⟨349525,524288⟩⟩, 1564)]
private def block34_044 : Block := ⟨patches34_044, by decide +kernel⟩

private def patches34_045 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨655360,786432⟩,⟨1114112,1179648⟩,⟨524288,699051⟩⟩, 1543)]
private def block34_045 : Block := ⟨patches34_045, by decide +kernel⟩

private def patches34_046 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨524288,655360⟩,⟨1245184,1310720⟩,⟨524288,699051⟩⟩, 1637)]
private def block34_046 : Block := ⟨patches34_046, by decide +kernel⟩

private def patches34_047 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨0,131072⟩,⟨1114112,1179648⟩,⟨524288,699051⟩⟩, 1637)]
private def block34_047 : Block := ⟨patches34_047, by decide +kernel⟩

private def patches34_048 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨131072,262144⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1638)]
private def block34_048 : Block := ⟨patches34_048, by decide +kernel⟩

private def patches34_049 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨262144,393216⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1543)]
private def block34_049 : Block := ⟨patches34_049, by decide +kernel⟩

private def patches34_050 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨393216,524288⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1557)]
private def block34_050 : Block := ⟨patches34_050, by decide +kernel⟩

private def patches34_051 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨0,131072⟩,⟨1507328,1572864⟩,⟨524288,699051⟩⟩, 1629)]
private def block34_051 : Block := ⟨patches34_051, by decide +kernel⟩

private def patches34_052 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨0,131072⟩,⟨1507328,1572864⟩,⟨524288,699051⟩⟩, 1629)]
private def block34_052 : Block := ⟨patches34_052, by decide +kernel⟩

private def patches34_053 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨131072,262144⟩,⟨1507328,1572864⟩,⟨524288,699051⟩⟩, 1629)]
private def block34_053 : Block := ⟨patches34_053, by decide +kernel⟩

private def patches34_054 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨262144,393216⟩,⟨1507328,1572864⟩,⟨524288,699051⟩⟩, 1630)]
private def block34_054 : Block := ⟨patches34_054, by decide +kernel⟩

private def patches34_055 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨524288,655360⟩,⟨1114112,1179648⟩,⟨524288,699051⟩⟩, 1639)]
private def block34_055 : Block := ⟨patches34_055, by decide +kernel⟩

private def patches34_056 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨655360,786432⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1543)]
private def block34_056 : Block := ⟨patches34_056, by decide +kernel⟩

private def patches34_057 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨655360,786432⟩,⟨1114112,1179648⟩,⟨524288,699051⟩⟩, 1669)]
private def block34_057 : Block := ⟨patches34_057, by decide +kernel⟩

private def patches34_058 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨786432,917504⟩,⟨1114112,1179648⟩,⟨524288,699051⟩⟩, 1543)]
private def block34_058 : Block := ⟨patches34_058, by decide +kernel⟩

private def patches34_059 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨917504,1048576⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1539)]
private def block34_059 : Block := ⟨patches34_059, by decide +kernel⟩

private def patches34_060 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨786432,917504⟩,⟨1179648,1245184⟩,⟨524288,699051⟩⟩, 1669)]
private def block34_060 : Block := ⟨patches34_060, by decide +kernel⟩

private def patches34_061 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨917504,1048576⟩,⟨1179648,1245184⟩,⟨524288,699051⟩⟩, 1557)]
private def block34_061 : Block := ⟨patches34_061, by decide +kernel⟩

private def patches34_062 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨917504,1048576⟩,⟨1245184,1310720⟩,⟨524288,699051⟩⟩, 1558)]
private def block34_062 : Block := ⟨patches34_062, by decide +kernel⟩

private def patches34_063 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨786432,917504⟩,⟨1310720,1376256⟩,⟨524288,699051⟩⟩, 1665)]
private def block34_063 : Block := ⟨patches34_063, by decide +kernel⟩

private def patches34_064 : Patches := [
  (⟨⟨3080192,3145728⟩,⟨917504,1048576⟩,⟨1376256,1441792⟩,⟨524288,699051⟩⟩, 1638)]
private def block34_064 : Block := ⟨patches34_064, by decide +kernel⟩

private def patches34_065 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨0,131072⟩,⟨1638400,1703936⟩,⟨174762,349525⟩⟩, 1540)]
private def block34_065 : Block := ⟨patches34_065, by decide +kernel⟩

private def patches34_066 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨131072,262144⟩,⟨1769472,1835008⟩,⟨174762,349525⟩⟩, 1588)]
private def block34_066 : Block := ⟨patches34_066, by decide +kernel⟩

private def patches34_067 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨0,131072⟩,⟨1638400,1703936⟩,⟨349525,524288⟩⟩, 1581)]
private def block34_067 : Block := ⟨patches34_067, by decide +kernel⟩

private def patches34_068 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨131072,262144⟩,⟨1638400,1703936⟩,⟨349525,524288⟩⟩, 1581)]
private def block34_068 : Block := ⟨patches34_068, by decide +kernel⟩

private def patches34_069 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨131072,262144⟩,⟨1638400,1703936⟩,⟨524288,699051⟩⟩, 1541)]
private def block34_069 : Block := ⟨patches34_069, by decide +kernel⟩

private def patches34_070 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨0,131072⟩,⟨1638400,1703936⟩,⟨349525,524288⟩⟩, 1581)]
private def block34_070 : Block := ⟨patches34_070, by decide +kernel⟩

private def patches34_071 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨0,131072⟩,⟨1638400,1703936⟩,⟨524288,699051⟩⟩, 1541)]
private def block34_071 : Block := ⟨patches34_071, by decide +kernel⟩

private def patches34_072 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨0,131072⟩,⟨1572864,1638400⟩,⟨524288,699051⟩⟩, 1541)]
private def block34_072 : Block := ⟨patches34_072, by decide +kernel⟩

private def patches34_073 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨0,131072⟩,⟨1638400,1703936⟩,⟨524288,699051⟩⟩, 1541)]
private def block34_073 : Block := ⟨patches34_073, by decide +kernel⟩

private def patches34_074 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨0,131072⟩,⟨1703936,1769472⟩,⟨349525,524288⟩⟩, 1546)]
private def block34_074 : Block := ⟨patches34_074, by decide +kernel⟩

private def patches34_075 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨0,131072⟩,⟨1769472,1835008⟩,⟨349525,524288⟩⟩, 1546)]
private def block34_075 : Block := ⟨patches34_075, by decide +kernel⟩

private def patches34_076 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨131072,262144⟩,⟨1769472,1835008⟩,⟨349525,524288⟩⟩, 1546)]
private def block34_076 : Block := ⟨patches34_076, by decide +kernel⟩

private def patches34_077 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨131072,262144⟩,⟨1769472,1835008⟩,⟨349525,524288⟩⟩, 1589)]
private def block34_077 : Block := ⟨patches34_077, by decide +kernel⟩

private def patches34_078 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨262144,393216⟩,⟨1769472,1835008⟩,⟨349525,524288⟩⟩, 1589)]
private def block34_078 : Block := ⟨patches34_078, by decide +kernel⟩

private def patches34_079 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨262144,393216⟩,⟨1769472,1835008⟩,⟨349525,524288⟩⟩, 1589)]
private def block34_079 : Block := ⟨patches34_079, by decide +kernel⟩

private def patches34_080 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨262144,393216⟩,⟨1769472,1835008⟩,⟨524288,699051⟩⟩, 1581)]
private def block34_080 : Block := ⟨patches34_080, by decide +kernel⟩

private def patches34_081 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨131072,262144⟩,⟨1703936,1769472⟩,⟨174762,349525⟩⟩, 1588)]
private def block34_081 : Block := ⟨patches34_081, by decide +kernel⟩

private def patches34_082 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨131072,262144⟩,⟨1769472,1835008⟩,⟨174762,349525⟩⟩, 1588)]
private def block34_082 : Block := ⟨patches34_082, by decide +kernel⟩

private def patches34_083 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨262144,393216⟩,⟨1769472,1835008⟩,⟨174762,349525⟩⟩, 1588)]
private def block34_083 : Block := ⟨patches34_083, by decide +kernel⟩

private def patches34_084 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨262144,393216⟩,⟨1769472,1835008⟩,⟨174762,349525⟩⟩, 1588)]
private def block34_084 : Block := ⟨patches34_084, by decide +kernel⟩

private def patches34_085 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨393216,524288⟩,⟨1769472,1835008⟩,⟨174762,349525⟩⟩, 1588)]
private def block34_085 : Block := ⟨patches34_085, by decide +kernel⟩

private def patches34_086 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨0,131072⟩,⟨1638400,1703936⟩,⟨349525,524288⟩⟩, 1581)]
private def block34_086 : Block := ⟨patches34_086, by decide +kernel⟩

private def patches34_087 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨131072,262144⟩,⟨1638400,1703936⟩,⟨349525,524288⟩⟩, 1581)]
private def block34_087 : Block := ⟨patches34_087, by decide +kernel⟩

private def patches34_088 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨131072,262144⟩,⟨1572864,1638400⟩,⟨524288,699051⟩⟩, 1541)]
private def block34_088 : Block := ⟨patches34_088, by decide +kernel⟩

private def patches34_089 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨131072,262144⟩,⟨1638400,1703936⟩,⟨524288,699051⟩⟩, 1541)]
private def block34_089 : Block := ⟨patches34_089, by decide +kernel⟩

private def patches34_090 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨131072,262144⟩,⟨1703936,1769472⟩,⟨349525,524288⟩⟩, 1580)]
private def block34_090 : Block := ⟨patches34_090, by decide +kernel⟩

private def patches34_091 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨131072,262144⟩,⟨1769472,1835008⟩,⟨349525,524288⟩⟩, 1589)]
private def block34_091 : Block := ⟨patches34_091, by decide +kernel⟩

private def patches34_092 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨262144,393216⟩,⟨1638400,1703936⟩,⟨349525,524288⟩⟩, 1581)]
private def block34_092 : Block := ⟨patches34_092, by decide +kernel⟩

private def patches34_093 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨262144,393216⟩,⟨1572864,1638400⟩,⟨524288,699051⟩⟩, 1629)]
private def block34_093 : Block := ⟨patches34_093, by decide +kernel⟩

private def patches34_094 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨262144,393216⟩,⟨1638400,1703936⟩,⟨524288,699051⟩⟩, 1541)]
private def block34_094 : Block := ⟨patches34_094, by decide +kernel⟩

private def patches34_095 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨262144,393216⟩,⟨1769472,1835008⟩,⟨349525,524288⟩⟩, 1589)]
private def block34_095 : Block := ⟨patches34_095, by decide +kernel⟩

private def patches34_096 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨262144,393216⟩,⟨1703936,1769472⟩,⟨349525,524288⟩⟩, 1580)]
private def block34_096 : Block := ⟨patches34_096, by decide +kernel⟩

private def patches34_097 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨262144,393216⟩,⟨1769472,1835008⟩,⟨349525,524288⟩⟩, 1589)]
private def block34_097 : Block := ⟨patches34_097, by decide +kernel⟩

private def patches34_098 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨262144,393216⟩,⟨1769472,1835008⟩,⟨524288,699051⟩⟩, 1581)]
private def block34_098 : Block := ⟨patches34_098, by decide +kernel⟩

private def patches34_099 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨262144,393216⟩,⟨1703936,1769472⟩,⟨524288,699051⟩⟩, 1621)]
private def block34_099 : Block := ⟨patches34_099, by decide +kernel⟩

private def patches34_100 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨262144,393216⟩,⟨1769472,1835008⟩,⟨524288,699051⟩⟩, 1581)]
private def block34_100 : Block := ⟨patches34_100, by decide +kernel⟩

private def patches34_101 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨393216,524288⟩,⟨1769472,1835008⟩,⟨524288,699051⟩⟩, 1581)]
private def block34_101 : Block := ⟨patches34_101, by decide +kernel⟩

private def patches34_102 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨393216,524288⟩,⟨1638400,1703936⟩,⟨524288,699051⟩⟩, 1541)]
private def block34_102 : Block := ⟨patches34_102, by decide +kernel⟩

private def patches34_103 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨393216,524288⟩,⟨1703936,1769472⟩,⟨524288,699051⟩⟩, 1622)]
private def block34_103 : Block := ⟨patches34_103, by decide +kernel⟩

private def patches34_104 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨393216,524288⟩,⟨1769472,1835008⟩,⟨524288,699051⟩⟩, 1581)]
private def block34_104 : Block := ⟨patches34_104, by decide +kernel⟩

def part34 : List Block := [block34_000, block34_001, block34_002, block34_003, block34_004, block34_005, block34_006, block34_007, block34_008, block34_009, block34_010, block34_011, block34_012, block34_013, block34_014, block34_015, block34_016, block34_017, block34_018, block34_019, block34_020, block34_021, block34_022, block34_023, block34_024, block34_025, block34_026, block34_027, block34_028, block34_029, block34_030, block34_031, block34_032, block34_033, block34_034, block34_035, block34_036, block34_037, block34_038, block34_039, block34_040, block34_041, block34_042, block34_043, block34_044, block34_045, block34_046, block34_047, block34_048, block34_049, block34_050, block34_051, block34_052, block34_053, block34_054, block34_055, block34_056, block34_057, block34_058, block34_059, block34_060, block34_061, block34_062, block34_063, block34_064, block34_065, block34_066, block34_067, block34_068, block34_069, block34_070, block34_071, block34_072, block34_073, block34_074, block34_075, block34_076, block34_077, block34_078, block34_079, block34_080, block34_081, block34_082, block34_083, block34_084, block34_085, block34_086, block34_087, block34_088, block34_089, block34_090, block34_091, block34_092, block34_093, block34_094, block34_095, block34_096, block34_097, block34_098, block34_099, block34_100, block34_101, block34_102, block34_103, block34_104]
end B4.Certificates
