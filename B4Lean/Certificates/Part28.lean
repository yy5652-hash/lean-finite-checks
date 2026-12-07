import B4Lean.Certificate

namespace B4.Certificates
set_option maxRecDepth 64000
set_option maxHeartbeats 0
set_option Elab.async false

private def patches28_000 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨-1179648,-1048576⟩,⟨1048576,1179648⟩,⟨0,174762⟩⟩, 1555)]
private def block28_000 : Block := ⟨patches28_000, by decide +kernel⟩

private def patches28_001 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨-1179648,-1048576⟩,⟨1179648,1310720⟩,⟨0,174762⟩⟩, 1543)]
private def block28_001 : Block := ⟨patches28_001, by decide +kernel⟩

private def patches28_002 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨-655360,-524288⟩,⟨1179648,1310720⟩,⟨0,174762⟩⟩, 1316)]
private def block28_002 : Block := ⟨patches28_002, by decide +kernel⟩

private def patches28_003 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨-524288,-393216⟩,⟨1048576,1179648⟩,⟨0,174762⟩⟩, 1316)]
private def block28_003 : Block := ⟨patches28_003, by decide +kernel⟩

private def patches28_004 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨-393216,-262144⟩,⟨1048576,1179648⟩,⟨0,174762⟩⟩, 1541)]
private def block28_004 : Block := ⟨patches28_004, by decide +kernel⟩

private def patches28_005 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨-262144,-131072⟩,⟨1048576,1179648⟩,⟨0,174762⟩⟩, 1316)]
private def block28_005 : Block := ⟨patches28_005, by decide +kernel⟩

private def patches28_006 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨-262144,-131072⟩,⟨1048576,1179648⟩,⟨0,174762⟩⟩, 1572)]
private def block28_006 : Block := ⟨patches28_006, by decide +kernel⟩

private def patches28_007 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨-131072,0⟩,⟨1048576,1179648⟩,⟨0,174762⟩⟩, 1316)]
private def block28_007 : Block := ⟨patches28_007, by decide +kernel⟩

private def patches28_008 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨-131072,0⟩,⟨1048576,1179648⟩,⟨0,174762⟩⟩, 1572)]
private def block28_008 : Block := ⟨patches28_008, by decide +kernel⟩

private def patches28_009 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨-262144,-131072⟩,⟨1179648,1310720⟩,⟨0,174762⟩⟩, 1541)]
private def block28_009 : Block := ⟨patches28_009, by decide +kernel⟩

private def patches28_010 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-262144,-131072⟩,⟨1179648,1310720⟩,⟨0,174762⟩⟩, 1572)]
private def block28_010 : Block := ⟨patches28_010, by decide +kernel⟩

private def patches28_011 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-131072,0⟩,⟨1179648,1310720⟩,⟨0,174762⟩⟩, 1572)]
private def block28_011 : Block := ⟨patches28_011, by decide +kernel⟩

private def patches28_012 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-393216,-262144⟩,⟨1310720,1441792⟩,⟨0,174762⟩⟩, 1828)]
private def block28_012 : Block := ⟨patches28_012, by decide +kernel⟩

private def patches28_013 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-262144,-131072⟩,⟨1441792,1572864⟩,⟨0,174762⟩⟩, 1541)]
private def block28_013 : Block := ⟨patches28_013, by decide +kernel⟩

private def patches28_014 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-131072,0⟩,⟨1441792,1572864⟩,⟨0,174762⟩⟩, 1540)]
private def block28_014 : Block := ⟨patches28_014, by decide +kernel⟩

private def patches28_015 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-1048576,-917504⟩,⟨1048576,1179648⟩,⟨699051,873813⟩⟩, 1392)]
private def block28_015 : Block := ⟨patches28_015, by decide +kernel⟩

private def patches28_016 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-917504,-786432⟩,⟨1048576,1179648⟩,⟨699051,873813⟩⟩, 1539)]
private def block28_016 : Block := ⟨patches28_016, by decide +kernel⟩

private def patches28_017 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-917504,-786432⟩,⟨1179648,1310720⟩,⟨699051,873813⟩⟩, 1391)]
private def block28_017 : Block := ⟨patches28_017, by decide +kernel⟩

private def patches28_018 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-786432,-655360⟩,⟨1048576,1179648⟩,⟨699051,873813⟩⟩, 1539)]
private def block28_018 : Block := ⟨patches28_018, by decide +kernel⟩

private def patches28_019 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-786432,-655360⟩,⟨1048576,1179648⟩,⟨699051,873813⟩⟩, 1539)]
private def block28_019 : Block := ⟨patches28_019, by decide +kernel⟩

private def patches28_020 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-786432,-655360⟩,⟨1179648,1310720⟩,⟨699051,873813⟩⟩, 1283)]
private def block28_020 : Block := ⟨patches28_020, by decide +kernel⟩

private def patches28_021 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-655360,-524288⟩,⟨1179648,1310720⟩,⟨699051,873813⟩⟩, 1283)]
private def block28_021 : Block := ⟨patches28_021, by decide +kernel⟩

private def patches28_022 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨-655360,-524288⟩,⟨1179648,1310720⟩,⟨699051,873813⟩⟩, 1289)]
private def block28_022 : Block := ⟨patches28_022, by decide +kernel⟩

private def patches28_023 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-655360,-524288⟩,⟨1048576,1179648⟩,⟨699051,873813⟩⟩, 1391)]
private def block28_023 : Block := ⟨patches28_023, by decide +kernel⟩

private def patches28_024 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-655360,-524288⟩,⟨1310720,1441792⟩,⟨699051,873813⟩⟩, 1302)]
private def block28_024 : Block := ⟨patches28_024, by decide +kernel⟩

private def patches28_025 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-655360,-524288⟩,⟨1441792,1572864⟩,⟨699051,873813⟩⟩, 1301)]
private def block28_025 : Block := ⟨patches28_025, by decide +kernel⟩

private def patches28_026 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-524288,-393216⟩,⟨1048576,1179648⟩,⟨699051,873813⟩⟩, 1283)]
private def block28_026 : Block := ⟨patches28_026, by decide +kernel⟩

private def patches28_027 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-524288,-393216⟩,⟨1048576,1179648⟩,⟨699051,873813⟩⟩, 1289)]
private def block28_027 : Block := ⟨patches28_027, by decide +kernel⟩

private def patches28_028 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-524288,-393216⟩,⟨1179648,1310720⟩,⟨699051,873813⟩⟩, 1289)]
private def block28_028 : Block := ⟨patches28_028, by decide +kernel⟩

private def patches28_029 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-524288,-393216⟩,⟨1179648,1310720⟩,⟨699051,873813⟩⟩, 1302)]
private def block28_029 : Block := ⟨patches28_029, by decide +kernel⟩

private def patches28_030 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-393216,-262144⟩,⟨1048576,1179648⟩,⟨699051,873813⟩⟩, 1289)]
private def block28_030 : Block := ⟨patches28_030, by decide +kernel⟩

private def patches28_031 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-393216,-262144⟩,⟨1179648,1310720⟩,⟨699051,873813⟩⟩, 1302)]
private def block28_031 : Block := ⟨patches28_031, by decide +kernel⟩

private def patches28_032 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-262144,-131072⟩,⟨1048576,1179648⟩,⟨699051,873813⟩⟩, 1539)]
private def block28_032 : Block := ⟨patches28_032, by decide +kernel⟩

private def patches28_033 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-262144,-131072⟩,⟨1048576,1179648⟩,⟨699051,873813⟩⟩, 1545)]
private def block28_033 : Block := ⟨patches28_033, by decide +kernel⟩

private def patches28_034 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-262144,-131072⟩,⟨1179648,1310720⟩,⟨699051,873813⟩⟩, 1545)]
private def block28_034 : Block := ⟨patches28_034, by decide +kernel⟩

private def patches28_035 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-262144,-131072⟩,⟨1179648,1310720⟩,⟨699051,873813⟩⟩, 1557)]
private def block28_035 : Block := ⟨patches28_035, by decide +kernel⟩

private def patches28_036 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨-524288,-393216⟩,⟨1310720,1441792⟩,⟨699051,873813⟩⟩, 1289)]
private def block28_036 : Block := ⟨patches28_036, by decide +kernel⟩

private def patches28_037 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨-524288,-393216⟩,⟨1310720,1441792⟩,⟨699051,873813⟩⟩, 1301)]
private def block28_037 : Block := ⟨patches28_037, by decide +kernel⟩

private def patches28_038 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-393216,-262144⟩,⟨1310720,1441792⟩,⟨699051,873813⟩⟩, 1287)]
private def block28_038 : Block := ⟨patches28_038, by decide +kernel⟩

private def patches28_039 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-524288,-393216⟩,⟨1441792,1572864⟩,⟨699051,873813⟩⟩, 1382)]
private def block28_039 : Block := ⟨patches28_039, by decide +kernel⟩

private def patches28_040 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-393216,-262144⟩,⟨1441792,1572864⟩,⟨699051,873813⟩⟩, 1287)]
private def block28_040 : Block := ⟨patches28_040, by decide +kernel⟩

private def patches28_041 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-393216,-262144⟩,⟨1441792,1572864⟩,⟨699051,873813⟩⟩, 1382)]
private def block28_041 : Block := ⟨patches28_041, by decide +kernel⟩

private def patches28_042 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨-262144,-131072⟩,⟨1310720,1441792⟩,⟨699051,873813⟩⟩, 1287)]
private def block28_042 : Block := ⟨patches28_042, by decide +kernel⟩

private def patches28_043 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-262144,-131072⟩,⟨1310720,1441792⟩,⟨699051,873813⟩⟩, 1543)]
private def block28_043 : Block := ⟨patches28_043, by decide +kernel⟩

private def patches28_044 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨-262144,-131072⟩,⟨1572864,1703936⟩,⟨0,174762⟩⟩, 1546)]
private def block28_044 : Block := ⟨patches28_044, by decide +kernel⟩

private def patches28_045 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-131072,0⟩,⟨1048576,1179648⟩,⟨699051,873813⟩⟩, 1539)]
private def block28_045 : Block := ⟨patches28_045, by decide +kernel⟩

private def patches28_046 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-131072,0⟩,⟨1179648,1310720⟩,⟨699051,873813⟩⟩, 1557)]
private def block28_046 : Block := ⟨patches28_046, by decide +kernel⟩

private def patches28_047 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-131072,0⟩,⟨1310720,1441792⟩,⟨699051,873813⟩⟩, 1557)]
private def block28_047 : Block := ⟨patches28_047, by decide +kernel⟩

private def patches28_048 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨-131072,0⟩,⟨1310720,1441792⟩,⟨699051,873813⟩⟩, 1639)]
private def block28_048 : Block := ⟨patches28_048, by decide +kernel⟩

private def patches28_049 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-262144,-131072⟩,⟨1441792,1572864⟩,⟨699051,873813⟩⟩, 1638)]
private def block28_049 : Block := ⟨patches28_049, by decide +kernel⟩

private def patches28_050 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-131072,0⟩,⟨1441792,1572864⟩,⟨699051,873813⟩⟩, 1544)]
private def block28_050 : Block := ⟨patches28_050, by decide +kernel⟩

private def patches28_051 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-655360,-524288⟩,⟨1703936,1835008⟩,⟨0,174762⟩⟩, 1541)]
private def block28_051 : Block := ⟨patches28_051, by decide +kernel⟩

private def patches28_052 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-524288,-393216⟩,⟨1703936,1835008⟩,⟨0,174762⟩⟩, 1541)]
private def block28_052 : Block := ⟨patches28_052, by decide +kernel⟩

private def patches28_053 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-393216,-262144⟩,⟨1703936,1835008⟩,⟨0,174762⟩⟩, 1332)]
private def block28_053 : Block := ⟨patches28_053, by decide +kernel⟩

private def patches28_054 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨-393216,-262144⟩,⟨1703936,1835008⟩,⟨0,174762⟩⟩, 1332)]
private def block28_054 : Block := ⟨patches28_054, by decide +kernel⟩

private def patches28_055 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-262144,-131072⟩,⟨1703936,1835008⟩,⟨0,174762⟩⟩, 1588)]
private def block28_055 : Block := ⟨patches28_055, by decide +kernel⟩

private def patches28_056 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-131072,0⟩,⟨1703936,1835008⟩,⟨0,174762⟩⟩, 1588)]
private def block28_056 : Block := ⟨patches28_056, by decide +kernel⟩

private def patches28_057 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-524288,-393216⟩,⟨1835008,1966080⟩,⟨0,174762⟩⟩, 1541)]
private def block28_057 : Block := ⟨patches28_057, by decide +kernel⟩

private def patches28_058 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨-262144,-131072⟩,⟨1835008,1966080⟩,⟨0,174762⟩⟩, 1340)]
private def block28_058 : Block := ⟨patches28_058, by decide +kernel⟩

private def patches28_059 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨-131072,0⟩,⟨1835008,1966080⟩,⟨0,174762⟩⟩, 1596)]
private def block28_059 : Block := ⟨patches28_059, by decide +kernel⟩

private def patches28_060 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-655360,-524288⟩,⟨1703936,1835008⟩,⟨699051,873813⟩⟩, 1541)]
private def block28_060 : Block := ⟨patches28_060, by decide +kernel⟩

private def patches28_061 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-393216,-262144⟩,⟨1572864,1703936⟩,⟨699051,873813⟩⟩, 1288)]
private def block28_061 : Block := ⟨patches28_061, by decide +kernel⟩

private def patches28_062 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨-393216,-262144⟩,⟨1572864,1703936⟩,⟨699051,873813⟩⟩, 1309)]
private def block28_062 : Block := ⟨patches28_062, by decide +kernel⟩

private def patches28_063 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨-524288,-393216⟩,⟨1703936,1835008⟩,⟨699051,873813⟩⟩, 1541)]
private def block28_063 : Block := ⟨patches28_063, by decide +kernel⟩

private def patches28_064 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨-524288,-393216⟩,⟨1703936,1835008⟩,⟨699051,873813⟩⟩, 1374)]
private def block28_064 : Block := ⟨patches28_064, by decide +kernel⟩

private def patches28_065 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-393216,-262144⟩,⟨1703936,1835008⟩,⟨699051,873813⟩⟩, 1317)]
private def block28_065 : Block := ⟨patches28_065, by decide +kernel⟩

private def patches28_066 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-262144,-131072⟩,⟨1572864,1703936⟩,⟨699051,873813⟩⟩, 1544)]
private def block28_066 : Block := ⟨patches28_066, by decide +kernel⟩

private def patches28_067 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨0,131072⟩,⟨393216,524288⟩,⟨0,174762⟩⟩, 1540)]
private def block28_067 : Block := ⟨patches28_067, by decide +kernel⟩

private def patches28_068 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨131072,262144⟩,⟨393216,524288⟩,⟨0,174762⟩⟩, 1547)]
private def block28_068 : Block := ⟨patches28_068, by decide +kernel⟩

private def patches28_069 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨524288,655360⟩,⟨393216,524288⟩,⟨0,174762⟩⟩, 1547)]
private def block28_069 : Block := ⟨patches28_069, by decide +kernel⟩

private def patches28_070 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨655360,786432⟩,⟨393216,524288⟩,⟨0,174762⟩⟩, 1547)]
private def block28_070 : Block := ⟨patches28_070, by decide +kernel⟩

private def patches28_071 : Patches := [
  (⟨⟨1900544,1966080⟩,⟨786432,917504⟩,⟨393216,524288⟩,⟨0,174762⟩⟩, 1547)]
private def block28_071 : Block := ⟨patches28_071, by decide +kernel⟩

private def patches28_072 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨917504,1048576⟩,⟨393216,524288⟩,⟨0,174762⟩⟩, 1547)]
private def block28_072 : Block := ⟨patches28_072, by decide +kernel⟩

private def patches28_073 : Patches := [
  (⟨⟨2031616,2097152⟩,⟨786432,917504⟩,⟨393216,524288⟩,⟨0,174762⟩⟩, 1547)]
private def block28_073 : Block := ⟨patches28_073, by decide +kernel⟩

private def patches28_074 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨0,131072⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 1540)]
private def block28_074 : Block := ⟨patches28_074, by decide +kernel⟩

private def patches28_075 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨131072,262144⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 1540)]
private def block28_075 : Block := ⟨patches28_075, by decide +kernel⟩

private def patches28_076 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨0,131072⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 1540)]
private def block28_076 : Block := ⟨patches28_076, by decide +kernel⟩

private def patches28_077 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨131072,262144⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 1540)]
private def block28_077 : Block := ⟨patches28_077, by decide +kernel⟩

private def patches28_078 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨262144,393216⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 1796)]
private def block28_078 : Block := ⟨patches28_078, by decide +kernel⟩

private def patches28_079 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨393216,524288⟩,⟨786432,917504⟩,⟨0,174762⟩⟩, 1540)]
private def block28_079 : Block := ⟨patches28_079, by decide +kernel⟩

private def patches28_080 : Patches := [
  (⟨⟨1703936,1769472⟩,⟨786432,917504⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 1284)]
private def block28_080 : Block := ⟨patches28_080, by decide +kernel⟩

private def patches28_081 : Patches := [
  (⟨⟨1769472,1835008⟩,⟨786432,917504⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 1284)]
private def block28_081 : Block := ⟨patches28_081, by decide +kernel⟩

private def patches28_082 : Patches := [
  (⟨⟨1703936,1769472⟩,⟨917504,1048576⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 1284)]
private def block28_082 : Block := ⟨patches28_082, by decide +kernel⟩

private def patches28_083 : Patches := [
  (⟨⟨1769472,1835008⟩,⟨917504,1048576⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 2015)]
private def block28_083 : Block := ⟨patches28_083, by decide +kernel⟩

private def patches28_084 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨524288,655360⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 1284)]
private def block28_084 : Block := ⟨patches28_084, by decide +kernel⟩

private def patches28_085 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨655360,786432⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 1540)]
private def block28_085 : Block := ⟨patches28_085, by decide +kernel⟩

private def patches28_086 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨655360,786432⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 1284)]
private def block28_086 : Block := ⟨patches28_086, by decide +kernel⟩

private def patches28_087 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨786432,917504⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 1540)]
private def block28_087 : Block := ⟨patches28_087, by decide +kernel⟩

private def patches28_088 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨524288,655360⟩,⟨786432,917504⟩,⟨0,174762⟩⟩, 1883)]
private def block28_088 : Block := ⟨patches28_088, by decide +kernel⟩

private def patches28_089 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨524288,655360⟩,⟨917504,1048576⟩,⟨0,174762⟩⟩, 1371)]
private def block28_089 : Block := ⟨patches28_089, by decide +kernel⟩

private def patches28_090 : Patches := [
  (⟨⟨2031616,2097152⟩,⟨524288,655360⟩,⟨917504,1048576⟩,⟨0,174762⟩⟩, 1627)]
private def block28_090 : Block := ⟨patches28_090, by decide +kernel⟩

private def patches28_091 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨655360,786432⟩,⟨917504,1048576⟩,⟨0,174762⟩⟩, 1540)]
private def block28_091 : Block := ⟨patches28_091, by decide +kernel⟩

private def patches28_092 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨917504,1048576⟩,⟨786432,917504⟩,⟨0,174762⟩⟩, 1284)]
private def block28_092 : Block := ⟨patches28_092, by decide +kernel⟩

private def patches28_093 : Patches := [
  (⟨⟨1703936,1769472⟩,⟨1048576,1179648⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 1555)]
private def block28_093 : Block := ⟨patches28_093, by decide +kernel⟩

private def patches28_094 : Patches := [
  (⟨⟨1703936,1769472⟩,⟨1048576,1179648⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 1403)]
private def block28_094 : Block := ⟨patches28_094, by decide +kernel⟩

private def patches28_095 : Patches := [
  (⟨⟨1703936,1769472⟩,⟨1179648,1310720⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 1635)]
private def block28_095 : Block := ⟨patches28_095, by decide +kernel⟩

private def patches28_096 : Patches := [
  (⟨⟨1703936,1769472⟩,⟨1310720,1441792⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 1547)]
private def block28_096 : Block := ⟨patches28_096, by decide +kernel⟩

private def patches28_097 : Patches := [
  (⟨⟨2031616,2097152⟩,⟨1441792,1572864⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 1547)]
private def block28_097 : Block := ⟨patches28_097, by decide +kernel⟩

private def patches28_098 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨1048576,1179648⟩,⟨786432,917504⟩,⟨0,174762⟩⟩, 1796)]
private def block28_098 : Block := ⟨patches28_098, by decide +kernel⟩

private def patches28_099 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨1441792,1572864⟩,⟨786432,917504⟩,⟨0,174762⟩⟩, 1663)]
private def block28_099 : Block := ⟨patches28_099, by decide +kernel⟩

private def patches28_100 : Patches := [
  (⟨⟨1835008,1900544⟩,⟨1572864,1703936⟩,⟨786432,917504⟩,⟨0,174762⟩⟩, 1547)]
private def block28_100 : Block := ⟨patches28_100, by decide +kernel⟩

private def patches28_101 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨1703936,1835008⟩,⟨786432,917504⟩,⟨0,174762⟩⟩, 1547)]
private def block28_101 : Block := ⟨patches28_101, by decide +kernel⟩

private def patches28_102 : Patches := [
  (⟨⟨2031616,2097152⟩,⟨1703936,1835008⟩,⟨786432,917504⟩,⟨0,174762⟩⟩, 1547)]
private def block28_102 : Block := ⟨patches28_102, by decide +kernel⟩

private def patches28_103 : Patches := [
  (⟨⟨2031616,2097152⟩,⟨786432,917504⟩,⟨1048576,1179648⟩,⟨0,174762⟩⟩, 1627)]
private def block28_103 : Block := ⟨patches28_103, by decide +kernel⟩

private def patches28_104 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨262144,393216⟩,⟨262144,393216⟩,⟨0,174762⟩⟩, 267)]
private def block28_104 : Block := ⟨patches28_104, by decide +kernel⟩

private def patches28_105 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨393216,524288⟩,⟨262144,393216⟩,⟨0,174762⟩⟩, 267)]
private def block28_105 : Block := ⟨patches28_105, by decide +kernel⟩

private def patches28_106 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨393216,524288⟩,⟨262144,393216⟩,⟨0,174762⟩⟩, 259)]
private def block28_106 : Block := ⟨patches28_106, by decide +kernel⟩

private def patches28_107 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨393216,524288⟩,⟨393216,524288⟩,⟨0,174762⟩⟩, 1667)]
private def block28_107 : Block := ⟨patches28_107, by decide +kernel⟩

private def patches28_108 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨131072,262144⟩,⟨393216,524288⟩,⟨0,174762⟩⟩, 1287)]
private def block28_108 : Block := ⟨patches28_108, by decide +kernel⟩

private def patches28_109 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨393216,524288⟩,⟨393216,524288⟩,⟨0,174762⟩⟩, 267)]
private def block28_109 : Block := ⟨patches28_109, by decide +kernel⟩

private def patches28_110 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨655360,786432⟩,⟨393216,524288⟩,⟨0,174762⟩⟩, 1547)]
private def block28_110 : Block := ⟨patches28_110, by decide +kernel⟩

private def patches28_111 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨524288,655360⟩,⟨393216,524288⟩,⟨0,174762⟩⟩, 1547)]
private def block28_111 : Block := ⟨patches28_111, by decide +kernel⟩

private def patches28_112 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨655360,786432⟩,⟨393216,524288⟩,⟨0,174762⟩⟩, 1291)]
private def block28_112 : Block := ⟨patches28_112, by decide +kernel⟩

private def patches28_113 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨786432,917504⟩,⟨393216,524288⟩,⟨0,174762⟩⟩, 779)]
private def block28_113 : Block := ⟨patches28_113, by decide +kernel⟩

private def patches28_114 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨786432,917504⟩,⟨393216,524288⟩,⟨0,174762⟩⟩, 391)]
private def block28_114 : Block := ⟨patches28_114, by decide +kernel⟩

private def patches28_115 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨0,131072⟩,⟨917504,1048576⟩,⟨0,174762⟩⟩, 1828)]
private def block28_115 : Block := ⟨patches28_115, by decide +kernel⟩

private def patches28_116 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨131072,262144⟩,⟨917504,1048576⟩,⟨0,174762⟩⟩, 1627)]
private def block28_116 : Block := ⟨patches28_116, by decide +kernel⟩

private def patches28_117 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨262144,393216⟩,⟨917504,1048576⟩,⟨0,174762⟩⟩, 1883)]
private def block28_117 : Block := ⟨patches28_117, by decide +kernel⟩

private def patches28_118 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨0,131072⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 1291)]
private def block28_118 : Block := ⟨patches28_118, by decide +kernel⟩

private def patches28_119 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨393216,524288⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 260)]
private def block28_119 : Block := ⟨patches28_119, by decide +kernel⟩

private def patches28_120 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨393216,524288⟩,⟨917504,1048576⟩,⟨699051,873813⟩⟩, 1539)]
private def block28_120 : Block := ⟨patches28_120, by decide +kernel⟩

private def patches28_121 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨393216,524288⟩,⟨917504,1048576⟩,⟨699051,873813⟩⟩, 1539)]
private def block28_121 : Block := ⟨patches28_121, by decide +kernel⟩

private def patches28_122 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨786432,917504⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 259)]
private def block28_122 : Block := ⟨patches28_122, by decide +kernel⟩

private def patches28_123 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨917504,1048576⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 259)]
private def block28_123 : Block := ⟨patches28_123, by decide +kernel⟩

private def patches28_124 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨917504,1048576⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 263)]
private def block28_124 : Block := ⟨patches28_124, by decide +kernel⟩

private def patches28_125 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨1179648,1310720⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 1547)]
private def block28_125 : Block := ⟨patches28_125, by decide +kernel⟩

private def patches28_126 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨1048576,1179648⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 1547)]
private def block28_126 : Block := ⟨patches28_126, by decide +kernel⟩

private def patches28_127 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨1179648,1310720⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 1291)]
private def block28_127 : Block := ⟨patches28_127, by decide +kernel⟩

private def patches28_128 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨1441792,1572864⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 1547)]
private def block28_128 : Block := ⟨patches28_128, by decide +kernel⟩

private def patches28_129 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨1441792,1572864⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 1547)]
private def block28_129 : Block := ⟨patches28_129, by decide +kernel⟩

private def patches28_130 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨1048576,1179648⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 1291)]
private def block28_130 : Block := ⟨patches28_130, by decide +kernel⟩

private def patches28_131 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨1048576,1179648⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 1671)]
private def block28_131 : Block := ⟨patches28_131, by decide +kernel⟩

private def patches28_132 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨1179648,1310720⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 1291)]
private def block28_132 : Block := ⟨patches28_132, by decide +kernel⟩

private def patches28_133 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨1179648,1310720⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 779)]
private def block28_133 : Block := ⟨patches28_133, by decide +kernel⟩

private def patches28_134 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨1441792,1572864⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 1547)]
private def block28_134 : Block := ⟨patches28_134, by decide +kernel⟩

private def patches28_135 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨1441792,1572864⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 1547)]
private def block28_135 : Block := ⟨patches28_135, by decide +kernel⟩

private def patches28_136 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨1703936,1835008⟩,⟨786432,917504⟩,⟨0,174762⟩⟩, 1547)]
private def block28_136 : Block := ⟨patches28_136, by decide +kernel⟩

private def patches28_137 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨1703936,1835008⟩,⟨786432,917504⟩,⟨0,174762⟩⟩, 1291)]
private def block28_137 : Block := ⟨patches28_137, by decide +kernel⟩

private def patches28_138 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨1835008,1966080⟩,⟨917504,1048576⟩,⟨0,174762⟩⟩, 1547)]
private def block28_138 : Block := ⟨patches28_138, by decide +kernel⟩

private def patches28_139 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨1835008,1966080⟩,⟨917504,1048576⟩,⟨0,174762⟩⟩, 1547)]
private def block28_139 : Block := ⟨patches28_139, by decide +kernel⟩

private def patches28_140 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨1703936,1835008⟩,⟨786432,917504⟩,⟨0,174762⟩⟩, 1547)]
private def block28_140 : Block := ⟨patches28_140, by decide +kernel⟩

private def patches28_141 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨1572864,1703936⟩,⟨786432,917504⟩,⟨0,174762⟩⟩, 1547)]
private def block28_141 : Block := ⟨patches28_141, by decide +kernel⟩

private def patches28_142 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨1835008,1966080⟩,⟨917504,1048576⟩,⟨0,174762⟩⟩, 1547)]
private def block28_142 : Block := ⟨patches28_142, by decide +kernel⟩

private def patches28_143 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨1835008,1966080⟩,⟨917504,1048576⟩,⟨0,174762⟩⟩, 1547)]
private def block28_143 : Block := ⟨patches28_143, by decide +kernel⟩

private def patches28_144 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨1048576,1179648⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 259)]
private def block28_144 : Block := ⟨patches28_144, by decide +kernel⟩

private def patches28_145 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨1179648,1310720⟩,⟨524288,655360⟩,⟨0,174762⟩⟩, 259)]
private def block28_145 : Block := ⟨patches28_145, by decide +kernel⟩

private def patches28_146 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨1048576,1179648⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 259)]
private def block28_146 : Block := ⟨patches28_146, by decide +kernel⟩

private def patches28_147 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨1179648,1310720⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 259)]
private def block28_147 : Block := ⟨patches28_147, by decide +kernel⟩

private def patches28_148 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨1441792,1572864⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 1291)]
private def block28_148 : Block := ⟨patches28_148, by decide +kernel⟩

private def patches28_149 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨1441792,1572864⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 1291)]
private def block28_149 : Block := ⟨patches28_149, by decide +kernel⟩

private def patches28_150 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨1310720,1441792⟩,⟨655360,786432⟩,⟨0,174762⟩⟩, 259)]
private def block28_150 : Block := ⟨patches28_150, by decide +kernel⟩

private def patches28_151 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨1572864,1703936⟩,⟨786432,917504⟩,⟨0,174762⟩⟩, 1643)]
private def block28_151 : Block := ⟨patches28_151, by decide +kernel⟩

private def patches28_152 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨1703936,1835008⟩,⟨786432,917504⟩,⟨0,174762⟩⟩, 1283)]
private def block28_152 : Block := ⟨patches28_152, by decide +kernel⟩

private def patches28_153 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨1703936,1835008⟩,⟨786432,917504⟩,⟨0,174762⟩⟩, 779)]
private def block28_153 : Block := ⟨patches28_153, by decide +kernel⟩

private def patches28_154 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨1835008,1966080⟩,⟨917504,1048576⟩,⟨0,174762⟩⟩, 1547)]
private def block28_154 : Block := ⟨patches28_154, by decide +kernel⟩

private def patches28_155 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨1835008,1966080⟩,⟨917504,1048576⟩,⟨0,174762⟩⟩, 1291)]
private def block28_155 : Block := ⟨patches28_155, by decide +kernel⟩

private def patches28_156 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨1835008,1966080⟩,⟨917504,1048576⟩,⟨0,174762⟩⟩, 1291)]
private def block28_156 : Block := ⟨patches28_156, by decide +kernel⟩

private def patches28_157 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨1835008,1966080⟩,⟨917504,1048576⟩,⟨0,174762⟩⟩, 1291)]
private def block28_157 : Block := ⟨patches28_157, by decide +kernel⟩

private def patches28_158 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨131072,262144⟩,⟨1048576,1179648⟩,⟨0,174762⟩⟩, 1316)]
private def block28_158 : Block := ⟨patches28_158, by decide +kernel⟩

private def patches28_159 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨131072,262144⟩,⟨1048576,1179648⟩,⟨0,174762⟩⟩, 1828)]
private def block28_159 : Block := ⟨patches28_159, by decide +kernel⟩

def part28 : List Block := [block28_000, block28_001, block28_002, block28_003, block28_004, block28_005, block28_006, block28_007, block28_008, block28_009, block28_010, block28_011, block28_012, block28_013, block28_014, block28_015, block28_016, block28_017, block28_018, block28_019, block28_020, block28_021, block28_022, block28_023, block28_024, block28_025, block28_026, block28_027, block28_028, block28_029, block28_030, block28_031, block28_032, block28_033, block28_034, block28_035, block28_036, block28_037, block28_038, block28_039, block28_040, block28_041, block28_042, block28_043, block28_044, block28_045, block28_046, block28_047, block28_048, block28_049, block28_050, block28_051, block28_052, block28_053, block28_054, block28_055, block28_056, block28_057, block28_058, block28_059, block28_060, block28_061, block28_062, block28_063, block28_064, block28_065, block28_066, block28_067, block28_068, block28_069, block28_070, block28_071, block28_072, block28_073, block28_074, block28_075, block28_076, block28_077, block28_078, block28_079, block28_080, block28_081, block28_082, block28_083, block28_084, block28_085, block28_086, block28_087, block28_088, block28_089, block28_090, block28_091, block28_092, block28_093, block28_094, block28_095, block28_096, block28_097, block28_098, block28_099, block28_100, block28_101, block28_102, block28_103, block28_104, block28_105, block28_106, block28_107, block28_108, block28_109, block28_110, block28_111, block28_112, block28_113, block28_114, block28_115, block28_116, block28_117, block28_118, block28_119, block28_120, block28_121, block28_122, block28_123, block28_124, block28_125, block28_126, block28_127, block28_128, block28_129, block28_130, block28_131, block28_132, block28_133, block28_134, block28_135, block28_136, block28_137, block28_138, block28_139, block28_140, block28_141, block28_142, block28_143, block28_144, block28_145, block28_146, block28_147, block28_148, block28_149, block28_150, block28_151, block28_152, block28_153, block28_154, block28_155, block28_156, block28_157, block28_158, block28_159]
end B4.Certificates
