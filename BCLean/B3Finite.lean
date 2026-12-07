import BCLean.B3.SmallData

namespace BC

def backStart : Shift → ℕ | .plus => 2 | .minus => 5

theorem b3_finite (s : Shift) {n : ℕ} (hn : backStart s ≤ n) (hu : n ≤ 1000000) :
    Found s true ThetaWindow n := by
  have hf : Found s true ThetaInt n := by
    cases s with
    | plus => exact B3.plusRoughSmall n hn (by omega)
    | minus => exact B3.minusRoughSmall n hn (by omega)
  obtain ⟨p,hp,hle,hpow⟩ := hf
  exact ⟨p,hp,hle,(theta_iff hle).mp hpow⟩

end BC
