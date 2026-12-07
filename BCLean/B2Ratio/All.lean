import BCLean.B2Ratio.S000
import BCLean.B2Ratio.S001
import BCLean.B2Ratio.S002
import BCLean.B2Ratio.S003
import BCLean.B2Ratio.S004
import BCLean.B2Ratio.S005
import BCLean.B2Ratio.S006
import BCLean.B2Ratio.S007
import BCLean.B2Ratio.S008
import BCLean.B2Ratio.S009
import BCLean.B2Ratio.S010
import BCLean.B2Ratio.S011
import BCLean.B2Ratio.S012
import BCLean.B2Ratio.S013
import BCLean.B2Ratio.S014
import BCLean.B2Ratio.S015
import BCLean.B2Ratio.S016
import BCLean.B2Ratio.S017
import BCLean.B2Ratio.S018
import BCLean.B2Ratio.S019
import BCLean.B2Ratio.S020
import BCLean.B2Ratio.S021
import BCLean.B2Ratio.S022
import BCLean.B2Ratio.S023

namespace BC.B2Ratio
def last : ℕ := 5386447036660450540916330844858876241125665597224232034155834091308042219830785593454769569851131004568573520693604525699138611130541876093294857497258420157726858952856146276821153979033130260400636918163379847169
theorem covered : Covered (ratioGap 1000) 8007869 last :=
  (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join (Covered.join S000 S001) S002) S003) S004) S005) S006) S007) S008) S009) S010) S011) S012) S013) S014) S015) S016) S017) S018) S019) S020) S021) S022) S023)
theorem endpoint : 2^709 ≤ last := by decide +kernel
end BC.B2Ratio
