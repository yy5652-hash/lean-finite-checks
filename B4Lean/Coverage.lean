import B4Lean.Certificates.Part00
import B4Lean.Certificates.Part01
import B4Lean.Certificates.Part02
import B4Lean.Certificates.Part03
import B4Lean.Certificates.Part04
import B4Lean.Certificates.Part05
import B4Lean.Certificates.Part06
import B4Lean.Certificates.Part07
import B4Lean.Certificates.Part08
import B4Lean.Certificates.Part09
import B4Lean.Certificates.Part10
import B4Lean.Certificates.Part11
import B4Lean.Certificates.Part12
import B4Lean.Certificates.Part13
import B4Lean.Certificates.Part14
import B4Lean.Certificates.Part15
import B4Lean.Certificates.Part16
import B4Lean.Certificates.Part17
import B4Lean.Certificates.Part18
import B4Lean.Certificates.Part19
import B4Lean.Certificates.Part20
import B4Lean.Certificates.Part21
import B4Lean.Certificates.Part22
import B4Lean.Certificates.Part23
import B4Lean.Certificates.Part24
import B4Lean.Certificates.Part25
import B4Lean.Certificates.Part26
import B4Lean.Certificates.Part27
import B4Lean.Certificates.Part28
import B4Lean.Certificates.Part29
import B4Lean.Certificates.Part30
import B4Lean.Certificates.Part31
import B4Lean.Certificates.Part32
import B4Lean.Certificates.Part33
import B4Lean.Certificates.Part34
import B4Lean.Certificates.Part35
import B4Lean.Certificates.Part36
import B4Lean.Certificates.Part37
import B4Lean.Certificates.Part38
import B4Lean.Certificates.Part39
import B4Lean.Certificates.Part40
namespace B4
open Certificates

def certifiedBlocks : List Block :=
  part00 ++
  part01 ++
  part02 ++
  part03 ++
  part04 ++
  part05 ++
  part06 ++
  part07 ++
  part08 ++
  part09 ++
  part10 ++
  part11 ++
  part12 ++
  part13 ++
  part14 ++
  part15 ++
  part16 ++
  part17 ++
  part18 ++
  part19 ++
  part20 ++
  part21 ++
  part22 ++
  part23 ++
  part24 ++
  part25 ++
  part26 ++
  part27 ++
  part28 ++
  part29 ++
  part30 ++
  part31 ++
  part32 ++
  part33 ++
  part34 ++
  part35 ++
  part36 ++
  part37 ++
  part38 ++
  part39 ++
  part40

/-- Union of the explicitly listed closed, kernel-checked boxes. -/
def CertifiedRegion (o : Outer) := InBlocks o certifiedBlocks

theorem finite_certificate {o : Outer} (inside : CertifiedRegion o)
    {t : ℝ} (ht : 0 < t) (he : t ≤ endpoint) : ¬ScalarSystem7 t o :=
  blocks_sound inside ht he

theorem system7_excluded {o : Outer} (inside : CertifiedRegion o)
    {t : ℝ} (ht : 0 < t) (he : t ≤ endpoint) : ¬System7 t o :=
  fun h => finite_certificate inside ht he (system7_scalar h)
end B4
