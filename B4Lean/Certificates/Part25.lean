import B4Lean.Certificate

namespace B4.Certificates
set_option maxRecDepth 64000
set_option maxHeartbeats 0
set_option Elab.async false

private def patches25_000 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨524288,655360⟩,⟨524288,655360⟩,⟨349525,524288⟩⟩, 1547)]
private def block25_000 : Block := ⟨patches25_000, by decide +kernel⟩

private def patches25_001 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨524288,655360⟩,⟨786432,917504⟩,⟨524288,699051⟩⟩, 1539)]
private def block25_001 : Block := ⟨patches25_001, by decide +kernel⟩

private def patches25_002 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨655360,786432⟩,⟨786432,917504⟩,⟨524288,699051⟩⟩, 1539)]
private def block25_002 : Block := ⟨patches25_002, by decide +kernel⟩

private def patches25_003 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨524288,655360⟩,⟨917504,1048576⟩,⟨524288,699051⟩⟩, 1557)]
private def block25_003 : Block := ⟨patches25_003, by decide +kernel⟩

private def patches25_004 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨524288,655360⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1291)]
private def block25_004 : Block := ⟨patches25_004, by decide +kernel⟩

private def patches25_005 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨655360,786432⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1547)]
private def block25_005 : Block := ⟨patches25_005, by decide +kernel⟩

private def patches25_006 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨655360,786432⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1291)]
private def block25_006 : Block := ⟨patches25_006, by decide +kernel⟩

private def patches25_007 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨786432,917504⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1547)]
private def block25_007 : Block := ⟨patches25_007, by decide +kernel⟩

private def patches25_008 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨786432,917504⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1547)]
private def block25_008 : Block := ⟨patches25_008, by decide +kernel⟩

private def patches25_009 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨786432,917504⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 1291)]
private def block25_009 : Block := ⟨patches25_009, by decide +kernel⟩

private def patches25_010 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨786432,917504⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 267)]
private def block25_010 : Block := ⟨patches25_010, by decide +kernel⟩

private def patches25_011 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨524288,655360⟩,⟨655360,786432⟩,⟨349525,524288⟩⟩, 1547)]
private def block25_011 : Block := ⟨patches25_011, by decide +kernel⟩

private def patches25_012 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨524288,655360⟩,⟨655360,786432⟩,⟨349525,524288⟩⟩, 1543)]
private def block25_012 : Block := ⟨patches25_012, by decide +kernel⟩

private def patches25_013 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨655360,786432⟩,⟨655360,786432⟩,⟨349525,524288⟩⟩, 1543)]
private def block25_013 : Block := ⟨patches25_013, by decide +kernel⟩

private def patches25_014 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨786432,917504⟩,⟨655360,786432⟩,⟨349525,524288⟩⟩, 1547)]
private def block25_014 : Block := ⟨patches25_014, by decide +kernel⟩

private def patches25_015 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨917504,1048576⟩,⟨786432,917504⟩,⟨524288,699051⟩⟩, 1539)]
private def block25_015 : Block := ⟨patches25_015, by decide +kernel⟩

private def patches25_016 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨131072,262144⟩,⟨786432,917504⟩,⟨524288,699051⟩⟩, 1461)]
private def block25_016 : Block := ⟨patches25_016, by decide +kernel⟩

private def patches25_017 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨262144,393216⟩,⟨786432,917504⟩,⟨524288,699051⟩⟩, 1283)]
private def block25_017 : Block := ⟨patches25_017, by decide +kernel⟩

private def patches25_018 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨262144,393216⟩,⟨786432,917504⟩,⟨524288,699051⟩⟩, 1461)]
private def block25_018 : Block := ⟨patches25_018, by decide +kernel⟩

private def patches25_019 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨393216,524288⟩,⟨786432,917504⟩,⟨524288,699051⟩⟩, 1283)]
private def block25_019 : Block := ⟨patches25_019, by decide +kernel⟩

private def patches25_020 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨393216,524288⟩,⟨786432,917504⟩,⟨524288,699051⟩⟩, 1283)]
private def block25_020 : Block := ⟨patches25_020, by decide +kernel⟩

private def patches25_021 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨393216,524288⟩,⟨917504,1048576⟩,⟨524288,699051⟩⟩, 1543)]
private def block25_021 : Block := ⟨patches25_021, by decide +kernel⟩

private def patches25_022 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨786432,917504⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 259)]
private def block25_022 : Block := ⟨patches25_022, by decide +kernel⟩

private def patches25_023 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨917504,1048576⟩,⟨524288,655360⟩,⟨174762,349525⟩⟩, 259)]
private def block25_023 : Block := ⟨patches25_023, by decide +kernel⟩

private def patches25_024 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨917504,1048576⟩,⟨655360,786432⟩,⟨174762,349525⟩⟩, 259)]
private def block25_024 : Block := ⟨patches25_024, by decide +kernel⟩

private def patches25_025 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨655360,786432⟩,⟨655360,786432⟩,⟨349525,524288⟩⟩, 1283)]
private def block25_025 : Block := ⟨patches25_025, by decide +kernel⟩

private def patches25_026 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨786432,917504⟩,⟨655360,786432⟩,⟨349525,524288⟩⟩, 1283)]
private def block25_026 : Block := ⟨patches25_026, by decide +kernel⟩

private def patches25_027 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨786432,917504⟩,⟨655360,786432⟩,⟨349525,524288⟩⟩, 1283)]
private def block25_027 : Block := ⟨patches25_027, by decide +kernel⟩

private def patches25_028 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨524288,655360⟩,⟨786432,917504⟩,⟨524288,699051⟩⟩, 1283)]
private def block25_028 : Block := ⟨patches25_028, by decide +kernel⟩

private def patches25_029 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨524288,655360⟩,⟨917504,1048576⟩,⟨524288,699051⟩⟩, 1557)]
private def block25_029 : Block := ⟨patches25_029, by decide +kernel⟩

private def patches25_030 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨655360,786432⟩,⟨917504,1048576⟩,⟨524288,699051⟩⟩, 1645)]
private def block25_030 : Block := ⟨patches25_030, by decide +kernel⟩

private def patches25_031 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨655360,786432⟩,⟨917504,1048576⟩,⟨524288,699051⟩⟩, 1283)]
private def block25_031 : Block := ⟨patches25_031, by decide +kernel⟩

private def patches25_032 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨917504,1048576⟩,⟨786432,917504⟩,⟨524288,699051⟩⟩, 1283)]
private def block25_032 : Block := ⟨patches25_032, by decide +kernel⟩

private def patches25_033 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨917504,1048576⟩,⟨786432,917504⟩,⟨349525,524288⟩⟩, 1557)]
private def block25_033 : Block := ⟨patches25_033, by decide +kernel⟩

private def patches25_034 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨786432,917504⟩,⟨917504,1048576⟩,⟨524288,699051⟩⟩, 1539)]
private def block25_034 : Block := ⟨patches25_034, by decide +kernel⟩

private def patches25_035 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨917504,1048576⟩,⟨917504,1048576⟩,⟨524288,699051⟩⟩, 1539)]
private def block25_035 : Block := ⟨patches25_035, by decide +kernel⟩

private def patches25_036 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨786432,917504⟩,⟨917504,1048576⟩,⟨524288,699051⟩⟩, 1283)]
private def block25_036 : Block := ⟨patches25_036, by decide +kernel⟩

private def patches25_037 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨1310720,1441792⟩,⟨655360,786432⟩,⟨174762,349525⟩⟩, 1547)]
private def block25_037 : Block := ⟨patches25_037, by decide +kernel⟩

private def patches25_038 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨1179648,1310720⟩,⟨655360,786432⟩,⟨174762,349525⟩⟩, 1547)]
private def block25_038 : Block := ⟨patches25_038, by decide +kernel⟩

private def patches25_039 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨1179648,1310720⟩,⟨655360,786432⟩,⟨174762,349525⟩⟩, 1547)]
private def block25_039 : Block := ⟨patches25_039, by decide +kernel⟩

private def patches25_040 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨1441792,1572864⟩,⟨786432,917504⟩,⟨174762,349525⟩⟩, 1547)]
private def block25_040 : Block := ⟨patches25_040, by decide +kernel⟩

private def patches25_041 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨1179648,1310720⟩,⟨917504,1048576⟩,⟨524288,699051⟩⟩, 1539)]
private def block25_041 : Block := ⟨patches25_041, by decide +kernel⟩

private def patches25_042 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨1179648,1310720⟩,⟨917504,1048576⟩,⟨524288,699051⟩⟩, 1539)]
private def block25_042 : Block := ⟨patches25_042, by decide +kernel⟩

private def patches25_043 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨1310720,1441792⟩,⟨786432,917504⟩,⟨349525,524288⟩⟩, 1547)]
private def block25_043 : Block := ⟨patches25_043, by decide +kernel⟩

private def patches25_044 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨1703936,1835008⟩,⟨917504,1048576⟩,⟨174762,349525⟩⟩, 1547)]
private def block25_044 : Block := ⟨patches25_044, by decide +kernel⟩

private def patches25_045 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨1703936,1835008⟩,⟨917504,1048576⟩,⟨174762,349525⟩⟩, 1547)]
private def block25_045 : Block := ⟨patches25_045, by decide +kernel⟩

private def patches25_046 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨1048576,1179648⟩,⟨655360,786432⟩,⟨174762,349525⟩⟩, 1547)]
private def block25_046 : Block := ⟨patches25_046, by decide +kernel⟩

private def patches25_047 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨1179648,1310720⟩,⟨655360,786432⟩,⟨174762,349525⟩⟩, 1547)]
private def block25_047 : Block := ⟨patches25_047, by decide +kernel⟩

private def patches25_048 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨1179648,1310720⟩,⟨655360,786432⟩,⟨174762,349525⟩⟩, 1539)]
private def block25_048 : Block := ⟨patches25_048, by decide +kernel⟩

private def patches25_049 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨1048576,1179648⟩,⟨655360,786432⟩,⟨174762,349525⟩⟩, 259)]
private def block25_049 : Block := ⟨patches25_049, by decide +kernel⟩

private def patches25_050 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨1179648,1310720⟩,⟨655360,786432⟩,⟨174762,349525⟩⟩, 259)]
private def block25_050 : Block := ⟨patches25_050, by decide +kernel⟩

private def patches25_051 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨1441792,1572864⟩,⟨786432,917504⟩,⟨174762,349525⟩⟩, 1547)]
private def block25_051 : Block := ⟨patches25_051, by decide +kernel⟩

private def patches25_052 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨1310720,1441792⟩,⟨786432,917504⟩,⟨174762,349525⟩⟩, 1547)]
private def block25_052 : Block := ⟨patches25_052, by decide +kernel⟩

private def patches25_053 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨1441792,1572864⟩,⟨786432,917504⟩,⟨174762,349525⟩⟩, 1291)]
private def block25_053 : Block := ⟨patches25_053, by decide +kernel⟩

private def patches25_054 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨1441792,1572864⟩,⟨786432,917504⟩,⟨174762,349525⟩⟩, 1539)]
private def block25_054 : Block := ⟨patches25_054, by decide +kernel⟩

private def patches25_055 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨1179648,1310720⟩,⟨786432,917504⟩,⟨349525,524288⟩⟩, 1547)]
private def block25_055 : Block := ⟨patches25_055, by decide +kernel⟩

private def patches25_056 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨1179648,1310720⟩,⟨917504,1048576⟩,⟨524288,699051⟩⟩, 1539)]
private def block25_056 : Block := ⟨patches25_056, by decide +kernel⟩

private def patches25_057 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨1048576,1179648⟩,⟨786432,917504⟩,⟨349525,524288⟩⟩, 1539)]
private def block25_057 : Block := ⟨patches25_057, by decide +kernel⟩

private def patches25_058 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨1048576,1179648⟩,⟨786432,917504⟩,⟨349525,524288⟩⟩, 1283)]
private def block25_058 : Block := ⟨patches25_058, by decide +kernel⟩

private def patches25_059 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨1048576,1179648⟩,⟨917504,1048576⟩,⟨524288,699051⟩⟩, 1539)]
private def block25_059 : Block := ⟨patches25_059, by decide +kernel⟩

private def patches25_060 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨1179648,1310720⟩,⟨917504,1048576⟩,⟨349525,524288⟩⟩, 1647)]
private def block25_060 : Block := ⟨patches25_060, by decide +kernel⟩

private def patches25_061 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨1179648,1310720⟩,⟨917504,1048576⟩,⟨349525,524288⟩⟩, 901)]
private def block25_061 : Block := ⟨patches25_061, by decide +kernel⟩

private def patches25_062 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨1703936,1835008⟩,⟨917504,1048576⟩,⟨174762,349525⟩⟩, 1547)]
private def block25_062 : Block := ⟨patches25_062, by decide +kernel⟩

private def patches25_063 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨1572864,1703936⟩,⟨917504,1048576⟩,⟨174762,349525⟩⟩, 1547)]
private def block25_063 : Block := ⟨patches25_063, by decide +kernel⟩

private def patches25_064 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨1703936,1835008⟩,⟨917504,1048576⟩,⟨174762,349525⟩⟩, 1291)]
private def block25_064 : Block := ⟨patches25_064, by decide +kernel⟩

private def patches25_065 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨1572864,1703936⟩,⟨917504,1048576⟩,⟨174762,349525⟩⟩, 1291)]
private def block25_065 : Block := ⟨patches25_065, by decide +kernel⟩

private def patches25_066 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨1572864,1703936⟩,⟨917504,1048576⟩,⟨174762,349525⟩⟩, 1392)]
private def block25_066 : Block := ⟨patches25_066, by decide +kernel⟩

private def patches25_067 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨0,131072⟩,⟨1179648,1310720⟩,⟨174762,349525⟩⟩, 1541)]
private def block25_067 : Block := ⟨patches25_067, by decide +kernel⟩

private def patches25_068 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨131072,262144⟩,⟨1179648,1310720⟩,⟨174762,349525⟩⟩, 1628)]
private def block25_068 : Block := ⟨patches25_068, by decide +kernel⟩

private def patches25_069 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨262144,393216⟩,⟨1048576,1179648⟩,⟨174762,349525⟩⟩, 1540)]
private def block25_069 : Block := ⟨patches25_069, by decide +kernel⟩

private def patches25_070 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨393216,524288⟩,⟨1048576,1179648⟩,⟨174762,349525⟩⟩, 1628)]
private def block25_070 : Block := ⟨patches25_070, by decide +kernel⟩

private def patches25_071 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨0,131072⟩,⟨1048576,1179648⟩,⟨349525,524288⟩⟩, 1565)]
private def block25_071 : Block := ⟨patches25_071, by decide +kernel⟩

private def patches25_072 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨131072,262144⟩,⟨1179648,1310720⟩,⟨349525,524288⟩⟩, 1564)]
private def block25_072 : Block := ⟨patches25_072, by decide +kernel⟩

private def patches25_073 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨393216,524288⟩,⟨1048576,1179648⟩,⟨349525,524288⟩⟩, 1564)]
private def block25_073 : Block := ⟨patches25_073, by decide +kernel⟩

private def patches25_074 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨262144,393216⟩,⟨1048576,1179648⟩,⟨524288,699051⟩⟩, 1543)]
private def block25_074 : Block := ⟨patches25_074, by decide +kernel⟩

private def patches25_075 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨262144,393216⟩,⟨1179648,1310720⟩,⟨349525,524288⟩⟩, 1564)]
private def block25_075 : Block := ⟨patches25_075, by decide +kernel⟩

private def patches25_076 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨393216,524288⟩,⟨1179648,1310720⟩,⟨524288,699051⟩⟩, 1638)]
private def block25_076 : Block := ⟨patches25_076, by decide +kernel⟩

private def patches25_077 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨0,131072⟩,⟨1048576,1179648⟩,⟨524288,699051⟩⟩, 1543)]
private def block25_077 : Block := ⟨patches25_077, by decide +kernel⟩

private def patches25_078 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨131072,262144⟩,⟨1179648,1310720⟩,⟨524288,699051⟩⟩, 1638)]
private def block25_078 : Block := ⟨patches25_078, by decide +kernel⟩

private def patches25_079 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨131072,262144⟩,⟨1441792,1572864⟩,⟨174762,349525⟩⟩, 1540)]
private def block25_079 : Block := ⟨patches25_079, by decide +kernel⟩

private def patches25_080 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨0,131072⟩,⟨1310720,1441792⟩,⟨349525,524288⟩⟩, 1564)]
private def block25_080 : Block := ⟨patches25_080, by decide +kernel⟩

private def patches25_081 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨131072,262144⟩,⟨1310720,1441792⟩,⟨524288,699051⟩⟩, 1637)]
private def block25_081 : Block := ⟨patches25_081, by decide +kernel⟩

private def patches25_082 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨0,131072⟩,⟨1310720,1441792⟩,⟨524288,699051⟩⟩, 1565)]
private def block25_082 : Block := ⟨patches25_082, by decide +kernel⟩

private def patches25_083 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨0,131072⟩,⟨1441792,1572864⟩,⟨349525,524288⟩⟩, 1541)]
private def block25_083 : Block := ⟨patches25_083, by decide +kernel⟩

private def patches25_084 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨524288,655360⟩,⟨1048576,1179648⟩,⟨524288,699051⟩⟩, 1543)]
private def block25_084 : Block := ⟨patches25_084, by decide +kernel⟩

private def patches25_085 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨786432,917504⟩,⟨1048576,1179648⟩,⟨524288,699051⟩⟩, 1461)]
private def block25_085 : Block := ⟨patches25_085, by decide +kernel⟩

private def patches25_086 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨917504,1048576⟩,⟨1048576,1179648⟩,⟨524288,699051⟩⟩, 1545)]
private def block25_086 : Block := ⟨patches25_086, by decide +kernel⟩

private def patches25_087 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨131072,262144⟩,⟨1703936,1835008⟩,⟨174762,349525⟩⟩, 1588)]
private def block25_087 : Block := ⟨patches25_087, by decide +kernel⟩

private def patches25_088 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨0,131072⟩,⟨1572864,1703936⟩,⟨349525,524288⟩⟩, 1621)]
private def block25_088 : Block := ⟨patches25_088, by decide +kernel⟩

private def patches25_089 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨131072,262144⟩,⟨1572864,1703936⟩,⟨524288,699051⟩⟩, 1541)]
private def block25_089 : Block := ⟨patches25_089, by decide +kernel⟩

private def patches25_090 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨0,131072⟩,⟨1703936,1835008⟩,⟨349525,524288⟩⟩, 1546)]
private def block25_090 : Block := ⟨patches25_090, by decide +kernel⟩

private def patches25_091 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨131072,262144⟩,⟨1703936,1835008⟩,⟨174762,349525⟩⟩, 1588)]
private def block25_091 : Block := ⟨patches25_091, by decide +kernel⟩

private def patches25_092 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨0,131072⟩,⟨1572864,1703936⟩,⟨524288,699051⟩⟩, 1541)]
private def block25_092 : Block := ⟨patches25_092, by decide +kernel⟩

private def patches25_093 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨131072,262144⟩,⟨1572864,1703936⟩,⟨524288,699051⟩⟩, 1541)]
private def block25_093 : Block := ⟨patches25_093, by decide +kernel⟩

private def patches25_094 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨0,131072⟩,⟨1703936,1835008⟩,⟨349525,524288⟩⟩, 1546)]
private def block25_094 : Block := ⟨patches25_094, by decide +kernel⟩

private def patches25_095 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨131072,262144⟩,⟨1703936,1835008⟩,⟨349525,524288⟩⟩, 1580)]
private def block25_095 : Block := ⟨patches25_095, by decide +kernel⟩

private def patches25_096 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨262144,393216⟩,⟨1703936,1835008⟩,⟨349525,524288⟩⟩, 1580)]
private def block25_096 : Block := ⟨patches25_096, by decide +kernel⟩

private def patches25_097 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨131072,262144⟩,⟨1835008,1966080⟩,⟨174762,349525⟩⟩, 1588)]
private def block25_097 : Block := ⟨patches25_097, by decide +kernel⟩

private def patches25_098 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨262144,393216⟩,⟨1966080,2097152⟩,⟨174762,349525⟩⟩, 1596)]
private def block25_098 : Block := ⟨patches25_098, by decide +kernel⟩

private def patches25_099 : Patches := [
  (⟨⟨3080192,3145728⟩,⟨393216,524288⟩,⟨1835008,1966080⟩,⟨174762,349525⟩⟩, 1588)]
private def block25_099 : Block := ⟨patches25_099, by decide +kernel⟩

private def patches25_100 : Patches := [
  (⟨⟨3080192,3145728⟩,⟨393216,524288⟩,⟨1966080,2097152⟩,⟨174762,349525⟩⟩, 1588)]
private def block25_100 : Block := ⟨patches25_100, by decide +kernel⟩

private def patches25_101 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨262144,393216⟩,⟨1835008,1966080⟩,⟨349525,524288⟩⟩, 1588)]
private def block25_101 : Block := ⟨patches25_101, by decide +kernel⟩

private def patches25_102 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨262144,393216⟩,⟨1835008,1966080⟩,⟨349525,524288⟩⟩, 1588)]
private def block25_102 : Block := ⟨patches25_102, by decide +kernel⟩

private def patches25_103 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨393216,524288⟩,⟨1966080,2097152⟩,⟨524288,699051⟩⟩, 1589)]
private def block25_103 : Block := ⟨patches25_103, by decide +kernel⟩

private def patches25_104 : Patches := [
  (⟨⟨3080192,3145728⟩,⟨524288,655360⟩,⟨1966080,2097152⟩,⟨174762,349525⟩⟩, 1596)]
private def block25_104 : Block := ⟨patches25_104, by decide +kernel⟩

private def patches25_105 : Patches := [
  (⟨⟨3080192,3145728⟩,⟨524288,655360⟩,⟨1835008,1966080⟩,⟨349525,524288⟩⟩, 1589)]
private def block25_105 : Block := ⟨patches25_105, by decide +kernel⟩

private def patches25_106 : Patches := [
  (⟨⟨3080192,3145728⟩,⟨524288,655360⟩,⟨1966080,2097152⟩,⟨349525,524288⟩⟩, 1588)]
private def block25_106 : Block := ⟨patches25_106, by decide +kernel⟩

private def patches25_107 : Patches := [
  (⟨⟨3080192,3145728⟩,⟨655360,786432⟩,⟨1966080,2097152⟩,⟨524288,699051⟩⟩, 1589)]
private def block25_107 : Block := ⟨patches25_107, by decide +kernel⟩

private def patches25_108 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨1310720,1441792⟩,⟨1048576,1179648⟩,⟨524288,699051⟩⟩, 1539)]
private def block25_108 : Block := ⟨patches25_108, by decide +kernel⟩

private def patches25_109 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨1441792,1572864⟩,⟨1048576,1179648⟩,⟨524288,699051⟩⟩, 1648)]
private def block25_109 : Block := ⟨patches25_109, by decide +kernel⟩

private def patches25_110 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨1835008,1966080⟩,⟨1048576,1179648⟩,⟨174762,349525⟩⟩, 1547)]
private def block25_110 : Block := ⟨patches25_110, by decide +kernel⟩

private def patches25_111 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨1703936,1835008⟩,⟨1048576,1179648⟩,⟨349525,524288⟩⟩, 1539)]
private def block25_111 : Block := ⟨patches25_111, by decide +kernel⟩

private def patches25_112 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨1703936,1835008⟩,⟨1048576,1179648⟩,⟨349525,524288⟩⟩, 1539)]
private def block25_112 : Block := ⟨patches25_112, by decide +kernel⟩

private def patches25_113 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨1572864,1703936⟩,⟨1179648,1310720⟩,⟨524288,699051⟩⟩, 1392)]
private def block25_113 : Block := ⟨patches25_113, by decide +kernel⟩

private def patches25_114 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨1835008,1966080⟩,⟨1179648,1310720⟩,⟨349525,524288⟩⟩, 1289)]
private def block25_114 : Block := ⟨patches25_114, by decide +kernel⟩

private def patches25_115 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨1835008,1966080⟩,⟨1310720,1441792⟩,⟨524288,699051⟩⟩, 1649)]
private def block25_115 : Block := ⟨patches25_115, by decide +kernel⟩

private def patches25_116 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨1966080,2097152⟩,⟨1441792,1572864⟩,⟨524288,699051⟩⟩, 1650)]
private def block25_116 : Block := ⟨patches25_116, by decide +kernel⟩

def part25 : List Block := [block25_000, block25_001, block25_002, block25_003, block25_004, block25_005, block25_006, block25_007, block25_008, block25_009, block25_010, block25_011, block25_012, block25_013, block25_014, block25_015, block25_016, block25_017, block25_018, block25_019, block25_020, block25_021, block25_022, block25_023, block25_024, block25_025, block25_026, block25_027, block25_028, block25_029, block25_030, block25_031, block25_032, block25_033, block25_034, block25_035, block25_036, block25_037, block25_038, block25_039, block25_040, block25_041, block25_042, block25_043, block25_044, block25_045, block25_046, block25_047, block25_048, block25_049, block25_050, block25_051, block25_052, block25_053, block25_054, block25_055, block25_056, block25_057, block25_058, block25_059, block25_060, block25_061, block25_062, block25_063, block25_064, block25_065, block25_066, block25_067, block25_068, block25_069, block25_070, block25_071, block25_072, block25_073, block25_074, block25_075, block25_076, block25_077, block25_078, block25_079, block25_080, block25_081, block25_082, block25_083, block25_084, block25_085, block25_086, block25_087, block25_088, block25_089, block25_090, block25_091, block25_092, block25_093, block25_094, block25_095, block25_096, block25_097, block25_098, block25_099, block25_100, block25_101, block25_102, block25_103, block25_104, block25_105, block25_106, block25_107, block25_108, block25_109, block25_110, block25_111, block25_112, block25_113, block25_114, block25_115, block25_116]
end B4.Certificates
