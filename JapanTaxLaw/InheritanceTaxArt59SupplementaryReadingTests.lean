import JapanTaxLaw.InheritanceTaxArt59SupplementaryReadingSpec

/-
# InheritanceTaxArt59SupplementaryReadingTests — kernel-decided checks

All checks are `rfl` / `by decide`, verified by the Lean kernel.
-/

namespace JapanTaxLaw.InheritanceTaxArt59SupplementaryReading

open Phrase

-- Three statutory substitutions, decided in the kernel.
example : readingSubstitution Phrase.itemOnePeriodMonths = Phrase.itemOnePeriod := rfl
example : readingSubstitution Phrase.itemOneAmountNet = Phrase.itemOneAmount := rfl
example : readingSubstitution Phrase.itemTwoInterestMonths = Phrase.itemTwoInterest := rfl

-- Non-targets are unchanged.
example : readingSubstitution Phrase.itemOnePeriod = Phrase.itemOnePeriod := rfl
example : readingSubstitution Phrase.itemOneAmount = Phrase.itemOneAmount := rfl
example : readingSubstitution Phrase.itemTwoInterest = Phrase.itemTwoInterest := rfl
example : readingSubstitution Phrase.unrelated = Phrase.unrelated := rfl

-- Spec agreement (universal theorems instantiated at boundary phrases).
example : readingSubstitution Phrase.itemOnePeriodMonths =
    specReading Phrase.itemOnePeriodMonths := spec_agrees Phrase.itemOnePeriodMonths
example : readingSubstitution Phrase.unrelated =
    specReading Phrase.unrelated := spec_agrees Phrase.unrelated

-- Boundary categories (kernel-decided numerals):
-- (a) zero input: the empty text has no substitution target (and the
--     saturating count returns zero).
example : 0 = substitutionCount [Phrase.unrelated] := by decide
example : substitutionCount [] = 0 := by decide
-- (b) small positive input: one original target phrase.
example : 1 = substitutionCount [Phrase.unrelated, Phrase.itemTwoInterestMonths] := by decide
example : substitutionCount [Phrase.itemOnePeriodMonths] = 1 := by decide
-- (c) saturation / identity: the reading clears every target, so the count
--     returns to zero even when every phrase was an original target.
example : 0 = substitutionCount (applyReading
    [Phrase.itemOnePeriodMonths, Phrase.itemOneAmountNet,
     Phrase.itemTwoInterestMonths]) := by decide
-- (d) unrelated text is not counted before or after the reading.
example : 0 = substitutionCount [Phrase.unrelated, Phrase.itemOnePeriod] := by decide
example : 1 = substitutionCount [Phrase.unrelated, Phrase.itemTwoInterestMonths] := by decide

-- Universal theorems at concrete texts.
example : (applyReading [Phrase.itemOnePeriodMonths, Phrase.unrelated]).length =
    [Phrase.itemOnePeriodMonths, Phrase.unrelated].length :=
  reading_preserves_length [Phrase.itemOnePeriodMonths, Phrase.unrelated]
example : substitutionCount (applyReading
    [Phrase.itemOneAmountNet, Phrase.unrelated]) = 0 :=
  reading_clears_targets [Phrase.itemOneAmountNet, Phrase.unrelated]
example : applyReading [Phrase.itemTwoInterestMonths] =
    [Phrase.itemTwoInterestMonths].map specReading :=
  spec_text_agrees [Phrase.itemTwoInterestMonths]

end JapanTaxLaw.InheritanceTaxArt59SupplementaryReading
