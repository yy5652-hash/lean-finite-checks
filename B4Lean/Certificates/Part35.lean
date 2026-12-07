import B4Lean.Certificate

namespace B4.Certificates
set_option maxRecDepth 64000
set_option maxHeartbeats 0
set_option Elab.async false

private def patches35_000 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨131072,262144⟩,⟨1835008,1900544⟩,⟨174762,349525⟩⟩, 1588)]
private def block35_000 : Block := ⟨patches35_000, by decide +kernel⟩

private def patches35_001 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨131072,262144⟩,⟨1900544,1966080⟩,⟨174762,349525⟩⟩, 1588)]
private def block35_001 : Block := ⟨patches35_001, by decide +kernel⟩

private def patches35_002 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨262144,393216⟩,⟨1835008,1900544⟩,⟨174762,349525⟩⟩, 1588)]
private def block35_002 : Block := ⟨patches35_002, by decide +kernel⟩

private def patches35_003 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨262144,393216⟩,⟨1900544,1966080⟩,⟨174762,349525⟩⟩, 1588)]
private def block35_003 : Block := ⟨patches35_003, by decide +kernel⟩

private def patches35_004 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨262144,393216⟩,⟨1966080,2031616⟩,⟨174762,349525⟩⟩, 1588)]
private def block35_004 : Block := ⟨patches35_004, by decide +kernel⟩

private def patches35_005 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨262144,393216⟩,⟨2031616,2097152⟩,⟨174762,349525⟩⟩, 1596)]
private def block35_005 : Block := ⟨patches35_005, by decide +kernel⟩

private def patches35_006 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨393216,524288⟩,⟨1835008,1900544⟩,⟨174762,349525⟩⟩, 1588)]
private def block35_006 : Block := ⟨patches35_006, by decide +kernel⟩

private def patches35_007 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨393216,524288⟩,⟨1900544,1966080⟩,⟨174762,349525⟩⟩, 1588)]
private def block35_007 : Block := ⟨patches35_007, by decide +kernel⟩

private def patches35_008 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨393216,524288⟩,⟨1966080,2031616⟩,⟨174762,349525⟩⟩, 1596)]
private def block35_008 : Block := ⟨patches35_008, by decide +kernel⟩

private def patches35_009 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨393216,524288⟩,⟨2031616,2097152⟩,⟨174762,349525⟩⟩, 1596)]
private def block35_009 : Block := ⟨patches35_009, by decide +kernel⟩

private def patches35_010 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨393216,524288⟩,⟨1835008,1900544⟩,⟨349525,524288⟩⟩, 1588)]
private def block35_010 : Block := ⟨patches35_010, by decide +kernel⟩

private def patches35_011 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨393216,524288⟩,⟨1900544,1966080⟩,⟨349525,524288⟩⟩, 1588)]
private def block35_011 : Block := ⟨patches35_011, by decide +kernel⟩

private def patches35_012 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨393216,524288⟩,⟨1900544,1966080⟩,⟨524288,699051⟩⟩, 1589)]
private def block35_012 : Block := ⟨patches35_012, by decide +kernel⟩

private def patches35_013 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨393216,524288⟩,⟨1900544,1966080⟩,⟨524288,699051⟩⟩, 1589)]
private def block35_013 : Block := ⟨patches35_013, by decide +kernel⟩

private def patches35_014 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨393216,524288⟩,⟨1966080,2031616⟩,⟨349525,524288⟩⟩, 1588)]
private def block35_014 : Block := ⟨patches35_014, by decide +kernel⟩

private def patches35_015 : Patches := [
  (⟨⟨3080192,3145728⟩,⟨524288,655360⟩,⟨1769472,1835008⟩,⟨349525,524288⟩⟩, 1580)]
private def block35_015 : Block := ⟨patches35_015, by decide +kernel⟩

private def patches35_016 : Patches := [
  (⟨⟨3080192,3145728⟩,⟨524288,655360⟩,⟨1703936,1769472⟩,⟨524288,699051⟩⟩, 1541)]
private def block35_016 : Block := ⟨patches35_016, by decide +kernel⟩

private def patches35_017 : Patches := [
  (⟨⟨3080192,3145728⟩,⟨524288,655360⟩,⟨1769472,1835008⟩,⟨524288,699051⟩⟩, 1621)]
private def block35_017 : Block := ⟨patches35_017, by decide +kernel⟩

private def patches35_018 : Patches := [
  (⟨⟨3080192,3145728⟩,⟨524288,655360⟩,⟨1835008,1900544⟩,⟨174762,349525⟩⟩, 1588)]
private def block35_018 : Block := ⟨patches35_018, by decide +kernel⟩

private def patches35_019 : Patches := [
  (⟨⟨3080192,3145728⟩,⟨524288,655360⟩,⟨1900544,1966080⟩,⟨174762,349525⟩⟩, 1588)]
private def block35_019 : Block := ⟨patches35_019, by decide +kernel⟩

private def patches35_020 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨524288,655360⟩,⟨1900544,1966080⟩,⟨349525,524288⟩⟩, 1588)]
private def block35_020 : Block := ⟨patches35_020, by decide +kernel⟩

private def patches35_021 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨524288,655360⟩,⟨1900544,1966080⟩,⟨524288,699051⟩⟩, 1589)]
private def block35_021 : Block := ⟨patches35_021, by decide +kernel⟩

private def patches35_022 : Patches := [
  (⟨⟨3080192,3145728⟩,⟨524288,655360⟩,⟨1835008,1900544⟩,⟨524288,699051⟩⟩, 1581)]
private def block35_022 : Block := ⟨patches35_022, by decide +kernel⟩

private def patches35_023 : Patches := [
  (⟨⟨3080192,3145728⟩,⟨524288,655360⟩,⟨1900544,1966080⟩,⟨524288,699051⟩⟩, 1580)]
private def block35_023 : Block := ⟨patches35_023, by decide +kernel⟩

private def patches35_024 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨524288,655360⟩,⟨1966080,2031616⟩,⟨349525,524288⟩⟩, 1588)]
private def block35_024 : Block := ⟨patches35_024, by decide +kernel⟩

private def patches35_025 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨524288,655360⟩,⟨2031616,2097152⟩,⟨349525,524288⟩⟩, 1588)]
private def block35_025 : Block := ⟨patches35_025, by decide +kernel⟩

private def patches35_026 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨1310720,1441792⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1539)]
private def block35_026 : Block := ⟨patches35_026, by decide +kernel⟩

private def patches35_027 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨1441792,1572864⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1539)]
private def block35_027 : Block := ⟨patches35_027, by decide +kernel⟩

private def patches35_028 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨1310720,1441792⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1539)]
private def block35_028 : Block := ⟨patches35_028, by decide +kernel⟩

private def patches35_029 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨1310720,1441792⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1539)]
private def block35_029 : Block := ⟨patches35_029, by decide +kernel⟩

private def patches35_030 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨1835008,1966080⟩,⟨1048576,1114112⟩,⟨174762,349525⟩⟩, 1539)]
private def block35_030 : Block := ⟨patches35_030, by decide +kernel⟩

private def patches35_031 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨1835008,1966080⟩,⟨1048576,1114112⟩,⟨174762,349525⟩⟩, 1547)]
private def block35_031 : Block := ⟨patches35_031, by decide +kernel⟩

private def patches35_032 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨1835008,1966080⟩,⟨1048576,1114112⟩,⟨174762,349525⟩⟩, 1547)]
private def block35_032 : Block := ⟨patches35_032, by decide +kernel⟩

private def patches35_033 : Patches := [
  (⟨⟨2162688,2228224⟩,⟨1703936,1835008⟩,⟨1048576,1114112⟩,⟨349525,524288⟩⟩, 1539)]
private def block35_033 : Block := ⟨patches35_033, by decide +kernel⟩

private def patches35_034 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨1703936,1835008⟩,⟨1048576,1114112⟩,⟨349525,524288⟩⟩, 1539)]
private def block35_034 : Block := ⟨patches35_034, by decide +kernel⟩

private def patches35_035 : Patches := [
  (⟨⟨2293760,2359296⟩,⟨1572864,1703936⟩,⟨1179648,1245184⟩,⟨524288,699051⟩⟩, 1648)]
private def block35_035 : Block := ⟨patches35_035, by decide +kernel⟩

private def patches35_036 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨1835008,1966080⟩,⟨1048576,1114112⟩,⟨174762,349525⟩⟩, 1547)]
private def block35_036 : Block := ⟨patches35_036, by decide +kernel⟩

private def patches35_037 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨1835008,1966080⟩,⟨1048576,1114112⟩,⟨174762,349525⟩⟩, 1547)]
private def block35_037 : Block := ⟨patches35_037, by decide +kernel⟩

private def patches35_038 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨1835008,1966080⟩,⟨1048576,1114112⟩,⟨174762,349525⟩⟩, 1547)]
private def block35_038 : Block := ⟨patches35_038, by decide +kernel⟩

private def patches35_039 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨1572864,1703936⟩,⟨1179648,1245184⟩,⟨524288,699051⟩⟩, 1648)]
private def block35_039 : Block := ⟨patches35_039, by decide +kernel⟩

private def patches35_040 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨1572864,1703936⟩,⟨1179648,1245184⟩,⟨524288,699051⟩⟩, 1648)]
private def block35_040 : Block := ⟨patches35_040, by decide +kernel⟩

private def patches35_041 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨1703936,1835008⟩,⟨1048576,1114112⟩,⟨349525,524288⟩⟩, 1539)]
private def block35_041 : Block := ⟨patches35_041, by decide +kernel⟩

private def patches35_042 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨1703936,1835008⟩,⟨1048576,1114112⟩,⟨349525,524288⟩⟩, 1539)]
private def block35_042 : Block := ⟨patches35_042, by decide +kernel⟩

private def patches35_043 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨1572864,1703936⟩,⟨1179648,1245184⟩,⟨524288,699051⟩⟩, 1649)]
private def block35_043 : Block := ⟨patches35_043, by decide +kernel⟩

private def patches35_044 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨1572864,1703936⟩,⟨1179648,1245184⟩,⟨524288,699051⟩⟩, 1649)]
private def block35_044 : Block := ⟨patches35_044, by decide +kernel⟩

private def patches35_045 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨1835008,1966080⟩,⟨1179648,1245184⟩,⟨349525,524288⟩⟩, 1648)]
private def block35_045 : Block := ⟨patches35_045, by decide +kernel⟩

private def patches35_046 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨1835008,1966080⟩,⟨1179648,1245184⟩,⟨349525,524288⟩⟩, 1648)]
private def block35_046 : Block := ⟨patches35_046, by decide +kernel⟩

private def patches35_047 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨1835008,1966080⟩,⟨1179648,1245184⟩,⟨349525,524288⟩⟩, 1648)]
private def block35_047 : Block := ⟨patches35_047, by decide +kernel⟩

private def patches35_048 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨1835008,1966080⟩,⟨1179648,1245184⟩,⟨349525,524288⟩⟩, 1648)]
private def block35_048 : Block := ⟨patches35_048, by decide +kernel⟩

private def patches35_049 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨1703936,1835008⟩,⟨1310720,1376256⟩,⟨524288,699051⟩⟩, 1649)]
private def block35_049 : Block := ⟨patches35_049, by decide +kernel⟩

private def patches35_050 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨1703936,1835008⟩,⟨1310720,1376256⟩,⟨524288,699051⟩⟩, 1649)]
private def block35_050 : Block := ⟨patches35_050, by decide +kernel⟩

private def patches35_051 : Patches := [
  (⟨⟨2359296,2424832⟩,⟨1966080,2097152⟩,⟨1310720,1376256⟩,⟨349525,524288⟩⟩, 1648)]
private def block35_051 : Block := ⟨patches35_051, by decide +kernel⟩

private def patches35_052 : Patches := [
  (⟨⟨2424832,2490368⟩,⟨1966080,2097152⟩,⟨1310720,1376256⟩,⟨349525,524288⟩⟩, 1648)]
private def block35_052 : Block := ⟨patches35_052, by decide +kernel⟩

private def patches35_053 : Patches := [
  (⟨⟨2490368,2555904⟩,⟨1966080,2097152⟩,⟨1310720,1376256⟩,⟨349525,524288⟩⟩, 1649)]
private def block35_053 : Block := ⟨patches35_053, by decide +kernel⟩

private def patches35_054 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨1966080,2097152⟩,⟨1310720,1376256⟩,⟨349525,524288⟩⟩, 1649)]
private def block35_054 : Block := ⟨patches35_054, by decide +kernel⟩

private def patches35_055 : Patches := [
  (⟨⟨2555904,2621440⟩,⟨1966080,2097152⟩,⟨1441792,1507328⟩,⟨524288,699051⟩⟩, 1539)]
private def block35_055 : Block := ⟨patches35_055, by decide +kernel⟩

private def patches35_056 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨1310720,1441792⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1539)]
private def block35_056 : Block := ⟨patches35_056, by decide +kernel⟩

private def patches35_057 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨1441792,1572864⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1539)]
private def block35_057 : Block := ⟨patches35_057, by decide +kernel⟩

private def patches35_058 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨1441792,1572864⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1539)]
private def block35_058 : Block := ⟨patches35_058, by decide +kernel⟩

private def patches35_059 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨1048576,1179648⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1539)]
private def block35_059 : Block := ⟨patches35_059, by decide +kernel⟩

private def patches35_060 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨1179648,1310720⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1539)]
private def block35_060 : Block := ⟨patches35_060, by decide +kernel⟩

private def patches35_061 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨1048576,1179648⟩,⟨1179648,1245184⟩,⟨524288,699051⟩⟩, 1539)]
private def block35_061 : Block := ⟨patches35_061, by decide +kernel⟩

private def patches35_062 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨1048576,1179648⟩,⟨1245184,1310720⟩,⟨524288,699051⟩⟩, 1558)]
private def block35_062 : Block := ⟨patches35_062, by decide +kernel⟩

private def patches35_063 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨1179648,1310720⟩,⟨1179648,1245184⟩,⟨524288,699051⟩⟩, 1539)]
private def block35_063 : Block := ⟨patches35_063, by decide +kernel⟩

private def patches35_064 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨1310720,1441792⟩,⟨1048576,1114112⟩,⟨349525,524288⟩⟩, 1539)]
private def block35_064 : Block := ⟨patches35_064, by decide +kernel⟩

private def patches35_065 : Patches := [
  (⟨⟨2949120,3014656⟩,⟨1441792,1572864⟩,⟨1048576,1114112⟩,⟨349525,524288⟩⟩, 1539)]
private def block35_065 : Block := ⟨patches35_065, by decide +kernel⟩

private def patches35_066 : Patches := [
  (⟨⟨2883584,2949120⟩,⟨1310720,1441792⟩,⟨1048576,1114112⟩,⟨524288,699051⟩⟩, 1539)]
private def block35_066 : Block := ⟨patches35_066, by decide +kernel⟩

private def patches35_067 : Patches := [
  (⟨⟨3080192,3145728⟩,⟨1441792,1572864⟩,⟨1245184,1310720⟩,⟨349525,524288⟩⟩, 1765)]
private def block35_067 : Block := ⟨patches35_067, by decide +kernel⟩

private def patches35_068 : Patches := [
  (⟨⟨3014656,3080192⟩,⟨1310720,1441792⟩,⟨1179648,1245184⟩,⟨524288,699051⟩⟩, 1549)]
private def block35_068 : Block := ⟨patches35_068, by decide +kernel⟩

private def patches35_069 : Patches := [
  (⟨⟨3080192,3145728⟩,⟨1179648,1310720⟩,⟨1310720,1376256⟩,⟨524288,699051⟩⟩, 1558)]
private def block35_069 : Block := ⟨patches35_069, by decide +kernel⟩

private def patches35_070 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨1835008,1966080⟩,⟨1048576,1114112⟩,⟨174762,349525⟩⟩, 1547)]
private def block35_070 : Block := ⟨patches35_070, by decide +kernel⟩

private def patches35_071 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨1835008,1966080⟩,⟨1048576,1114112⟩,⟨174762,349525⟩⟩, 1539)]
private def block35_071 : Block := ⟨patches35_071, by decide +kernel⟩

private def patches35_072 : Patches := [
  (⟨⟨2818048,2883584⟩,⟨1835008,1966080⟩,⟨1048576,1114112⟩,⟨174762,349525⟩⟩, 1547)]
private def block35_072 : Block := ⟨patches35_072, by decide +kernel⟩

private def patches35_073 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨1572864,1703936⟩,⟨1179648,1245184⟩,⟨524288,699051⟩⟩, 1649)]
private def block35_073 : Block := ⟨patches35_073, by decide +kernel⟩

private def patches35_074 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨1572864,1703936⟩,⟨1179648,1245184⟩,⟨524288,699051⟩⟩, 1649)]
private def block35_074 : Block := ⟨patches35_074, by decide +kernel⟩

private def patches35_075 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨1572864,1703936⟩,⟨1179648,1245184⟩,⟨524288,699051⟩⟩, 1649)]
private def block35_075 : Block := ⟨patches35_075, by decide +kernel⟩

private def patches35_076 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨1835008,1966080⟩,⟨1179648,1245184⟩,⟨349525,524288⟩⟩, 1648)]
private def block35_076 : Block := ⟨patches35_076, by decide +kernel⟩

private def patches35_077 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨1835008,1966080⟩,⟨1179648,1245184⟩,⟨349525,524288⟩⟩, 1648)]
private def block35_077 : Block := ⟨patches35_077, by decide +kernel⟩

private def patches35_078 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨1835008,1966080⟩,⟨1179648,1245184⟩,⟨349525,524288⟩⟩, 1649)]
private def block35_078 : Block := ⟨patches35_078, by decide +kernel⟩

private def patches35_079 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨1966080,2097152⟩,⟨1310720,1376256⟩,⟨349525,524288⟩⟩, 1649)]
private def block35_079 : Block := ⟨patches35_079, by decide +kernel⟩

private def patches35_080 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨1835008,1966080⟩,⟨1310720,1376256⟩,⟨524288,699051⟩⟩, 1539)]
private def block35_080 : Block := ⟨patches35_080, by decide +kernel⟩

private def patches35_081 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨1835008,1966080⟩,⟨1310720,1376256⟩,⟨524288,699051⟩⟩, 1539)]
private def block35_081 : Block := ⟨patches35_081, by decide +kernel⟩

private def patches35_082 : Patches := [
  (⟨⟨2621440,2686976⟩,⟨1966080,2097152⟩,⟨1441792,1507328⟩,⟨524288,699051⟩⟩, 1539)]
private def block35_082 : Block := ⟨patches35_082, by decide +kernel⟩

private def patches35_083 : Patches := [
  (⟨⟨2686976,2752512⟩,⟨1966080,2097152⟩,⟨1441792,1507328⟩,⟨524288,699051⟩⟩, 1539)]
private def block35_083 : Block := ⟨patches35_083, by decide +kernel⟩

def part35 : List Block := [block35_000, block35_001, block35_002, block35_003, block35_004, block35_005, block35_006, block35_007, block35_008, block35_009, block35_010, block35_011, block35_012, block35_013, block35_014, block35_015, block35_016, block35_017, block35_018, block35_019, block35_020, block35_021, block35_022, block35_023, block35_024, block35_025, block35_026, block35_027, block35_028, block35_029, block35_030, block35_031, block35_032, block35_033, block35_034, block35_035, block35_036, block35_037, block35_038, block35_039, block35_040, block35_041, block35_042, block35_043, block35_044, block35_045, block35_046, block35_047, block35_048, block35_049, block35_050, block35_051, block35_052, block35_053, block35_054, block35_055, block35_056, block35_057, block35_058, block35_059, block35_060, block35_061, block35_062, block35_063, block35_064, block35_065, block35_066, block35_067, block35_068, block35_069, block35_070, block35_071, block35_072, block35_073, block35_074, block35_075, block35_076, block35_077, block35_078, block35_079, block35_080, block35_081, block35_082, block35_083]
end B4.Certificates
