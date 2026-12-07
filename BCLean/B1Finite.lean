import BCLean.B1.All
import BCLean.B1.SmallData

namespace BC

theorem b1_finite (s : Shift) {n : ℕ} (hn : 5584 ≤ n) (hu : n < B1.last+s.offset) :
    Found s true (Ratio 100) n := by
  by_cases hl : 1009991+s.offset ≤ n
  · exact ratio_of_chain B1.covered s true hl hu
  · cases s with
    | plus => exact B1.plusRoughSmall n hn (by simpa [Shift.offset] using Nat.lt_of_not_ge hl)
    | minus => exact B1.minusRoughSmall n hn (by simpa [Shift.offset] using Nat.lt_of_not_ge hl)

end BC
