import JapanTaxLaw.IndirectShareRatioArt39_2
import JapanTaxLaw.IndirectShareRatioArt39_2Spec

/-!
Kernel-decided examples for the exact-ratio slice in art.39の2(2).
They exercise direct ratio arithmetic, below/at/above threshold, and the
implementation/specification bridge. No ownership-chain facts are inferred.
-/

namespace JapanTaxLaw.IndirectShareRatioArt39_2

example : (directOwnershipRatio 50 100 (by decide)).numerator = 50 := rfl
example : (directOwnershipRatio 50 100 (by decide)).denominator = 100 := rfl

example : reachesFiftyPercent ⟨24, 100, by decide⟩ ⟨25, 100, by decide⟩ = false := by decide
example : reachesFiftyPercent ⟨1, 4, by decide⟩ ⟨1, 4, by decide⟩ = true := by decide
example : reachesFiftyPercent ⟨25, 100, by decide⟩ ⟨26, 100, by decide⟩ = true := by decide
example : reachesFiftyPercent ⟨0, 1, by decide⟩ ⟨1, 2, by decide⟩ = true := by decide
example : reachesFiftyPercent ⟨1, 2, by decide⟩ ⟨0, 1, by decide⟩ = true := by decide

example (direct indirect : ShareRatio) :
    reachesFiftyPercent direct indirect = specReachesFiftyPercent direct indirect :=
  implementation_agrees_with_spec direct indirect

end JapanTaxLaw.IndirectShareRatioArt39_2
