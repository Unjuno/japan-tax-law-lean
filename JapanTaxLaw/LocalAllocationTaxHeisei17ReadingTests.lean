import JapanTaxLaw.LocalAllocationTaxHeisei17ReadingSpec

/-
# LocalAllocationTaxHeisei17ReadingTests — kernel-decided checks

All checks are `rfl` / `by decide` or applications of kernel-checked theorems.
-/

namespace JapanTaxLaw.LocalAllocationTaxHeisei17Reading

open Phrase
open AdjSlot

-- The eight substitutions, decided in the kernel.
example : readingSubstitution (original lightOil) = substituted lightOil := rfl
example : readingSubstitution (original localConsumption) = substituted localConsumption := rfl
example : readingSubstitution (original tobacco) = substituted tobacco := rfl
example : readingSubstitution (original automobile) = substituted automobile := rfl
example : readingSubstitution (original business) = substituted business := rfl
example : readingSubstitution (original tobaccoMunicipal) = substituted tobaccoMunicipal := rfl
example : readingSubstitution (original consumptionMunicipal) = substituted consumptionMunicipal := rfl
example : readingSubstitution (original automobileMunicipal) = substituted automobileMunicipal := rfl

-- Non-targets are unchanged.
example : readingSubstitution (substituted lightOil) = substituted lightOil := rfl
example : readingSubstitution unrelated = unrelated := rfl

-- Boundary categories (kernel-decided numerals):
-- (a) zero input / floor.
example : 0 = substitutionCount [] := by decide
example : substitutionCount [unrelated] = 0 := by decide
-- (b) small-input count of substitute targets.
example : 1 = substitutionCount [original lightOil] := by decide
example : substitutionCount [original lightOil] = 1 := by decide
-- (c) just below / at / just above the statutory 75/100 factor (百分の七十五).
example : 74 = adjustmentRateNumerator - 1 := by decide
example : 75 = adjustmentRateNumerator := by decide
example : 76 = adjustmentRateNumerator + 1 := by decide
example : adjustedAmount 0 = 0 := by decide
example : adjustedAmount 100 = 75 := by decide

-- Universal theorems instantiated at concrete texts.
example : readingSubstitution (original tobacco) = specReading (original tobacco) :=
  spec_agrees (original tobacco)
example : (applyReading [original lightOil, unrelated]).length =
    [original lightOil, unrelated].length :=
  reading_preserves_length [original lightOil, unrelated]
example : substitutionCount (applyReading [original lightOil, original tobacco]) = 0 :=
  reading_clears_targets [original lightOil, original tobacco]
example : adjustedAmount 1000 <= 1000 := adjusted_never_exceeds 1000

end JapanTaxLaw.LocalAllocationTaxHeisei17Reading
