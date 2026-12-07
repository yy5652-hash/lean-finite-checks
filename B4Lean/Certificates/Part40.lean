import B4Lean.Certificate

namespace B4.Certificates
set_option maxRecDepth 64000
set_option maxHeartbeats 0
set_option Elab.async false

private def patches40_000 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-393216,-262144⟩,⟨1179648,1245184⟩,⟨0,87381⟩⟩, 1316)]
private def block40_000 : Block := ⟨patches40_000, by decide +kernel⟩

private def patches40_001 : Patches := [
  (⟨⟨2228224,2293760⟩,⟨-393216,-262144⟩,⟨1179648,1245184⟩,⟨87381,174762⟩⟩, 1316)]
private def block40_001 : Block := ⟨patches40_001, by decide +kernel⟩

private def patches40_002 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨786432,917504⟩,⟨917504,983040⟩,⟨0,87381⟩⟩, 1371)]
private def block40_002 : Block := ⟨patches40_002, by decide +kernel⟩

private def patches40_003 : Patches := [
  (⟨⟨1966080,2031616⟩,⟨786432,917504⟩,⟨917504,983040⟩,⟨87381,174762⟩⟩, 1371)]
private def block40_003 : Block := ⟨patches40_003, by decide +kernel⟩

private def patches40_004 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨524288,655360⟩,⟨1048576,1114112⟩,⟨0,87381⟩⟩, 1316)]
private def block40_004 : Block := ⟨patches40_004, by decide +kernel⟩

private def patches40_005 : Patches := [
  (⟨⟨2097152,2162688⟩,⟨524288,655360⟩,⟨1048576,1114112⟩,⟨87381,174762⟩⟩, 1316)]
private def block40_005 : Block := ⟨patches40_005, by decide +kernel⟩

private def patches40_006 : Patches := [
  (⟨⟨3276800,3342336⟩,⟨917504,1048576⟩,⟨2228224,2293760⟩,⟨0,87381⟩⟩, 1332)]
private def block40_006 : Block := ⟨patches40_006, by decide +kernel⟩

private def patches40_007 : Patches := [
  (⟨⟨3276800,3342336⟩,⟨917504,1048576⟩,⟨2228224,2293760⟩,⟨87381,174762⟩⟩, 1332)]
private def block40_007 : Block := ⟨patches40_007, by decide +kernel⟩

private def patches40_008 : Patches := [
  (⟨⟨2752512,2818048⟩,⟨-524288,-458752⟩,⟨1769472,1835008⟩,⟨87381,174762⟩⟩, 1),
  (⟨⟨3080192,3145728⟩,⟨720896,786432⟩,⟨2097152,2162688⟩,⟨0,87381⟩⟩, 1),
  (⟨⟨2228224,2260992⟩,⟨-917504,-851968⟩,⟨1245184,1310720⟩,⟨174762,262143⟩⟩, 1),
  (⟨⟨2293760,2326528⟩,⟨-917504,-851968⟩,⟨1310720,1376256⟩,⟨0,87381⟩⟩, 1),
  (⟨⟨2359296,2392064⟩,⟨-786432,-720896⟩,⟨1376256,1441792⟩,⟨87381,174762⟩⟩, 1),
  (⟨⟨2424832,2457600⟩,⟨-655360,-589824⟩,⟨1441792,1507328⟩,⟨0,87381⟩⟩, 1),
  (⟨⟨2424832,2457600⟩,⟨-655360,-589824⟩,⟨1441792,1507328⟩,⟨87381,174762⟩⟩, 1),
  (⟨⟨2719744,2752512⟩,⟨-524288,-458752⟩,⟨1638400,1703936⟩,⟨174762,262143⟩⟩, 1)]
private def block40_008 : Block := ⟨patches40_008, by decide +kernel⟩

def part40 : List Block := [block40_000, block40_001, block40_002, block40_003, block40_004, block40_005, block40_006, block40_007, block40_008]
end B4.Certificates
