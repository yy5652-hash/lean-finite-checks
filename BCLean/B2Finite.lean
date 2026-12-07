import BCLean.B2Ratio.All
import BCLean.B2Ratio.SmallData
import BCLean.B2Log.All
import BCLean.B2Log.SmallData
import BCLean.B3Finite

namespace BC

def ratioStart : Shift → Bool → ℕ
  | .plus, false => 143928
  | .minus, false => 158393
  | .plus, true => 227766
  | .minus, true => 212459

theorem b2_ratio_finite (s : Shift) (r : Bool) {n : ℕ} (hn : ratioStart s r ≤ n)
    (hu : n < B2Ratio.last+s.offset) : Found s r (Ratio 1000) n := by
  by_cases hl : 8007869+s.offset ≤ n
  · exact ratio_of_chain B2Ratio.covered s r hl hu
  · cases s <;> cases r
    · exact B2Ratio.plusPlainSmall n hn (by simpa [Shift.offset] using Nat.lt_of_not_ge hl)
    · exact B2Ratio.plusRoughSmall n hn (by simpa [Shift.offset] using Nat.lt_of_not_ge hl)
    · exact B2Ratio.minusPlainSmall n hn (by simpa [Shift.offset] using Nat.lt_of_not_ge hl)
    · exact B2Ratio.minusRoughSmall n hn (by simpa [Shift.offset] using Nat.lt_of_not_ge hl)

theorem b2_log_finite (s : Shift) {n : ℕ} (hn : backStart s ≤ n)
    (hu : n < B2Log.last+s.offset) : Found s true LogWindow n := by
  by_cases hl : 8461511+s.offset ≤ n
  · exact log_of_chain B2Log.covered s hl hu (by omega)
  · cases s with
    | plus => exact B2Log.plusRoughSmall n hn (by simpa [Shift.offset] using Nat.lt_of_not_ge hl)
    | minus => exact B2Log.minusRoughSmall n hn (by simpa [Shift.offset] using Nat.lt_of_not_ge hl)

end BC
