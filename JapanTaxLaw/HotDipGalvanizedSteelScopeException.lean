import JapanTaxLaw.TaxFinance

/-
# HotDipGalvanizedSteelScopeException

Exact source unit: 508CO0000000254, enforced revision
508CO0000000254_20260808_000000000000000, Article 1(1)(1)(ロ),
`NORM|1be7d7e200882d1e5b33e396e9177c98d086cf3a5552f4abcb2515d32670cda5`.

The source clause defines one goods branch using tariff headings 7225.92 or
7226.99, hot-dip galvanizing, an other-alloy-steel base, an inclusive threshold
for at least one of boron/manganese/titanium, and strict below-threshold
conditions for the other elements. It then excludes goods meeting any of seven
listed sibling subitems.

This module models only the Boolean shape of that branch. Tariff-note threshold
fractions, tariff classification, material classification and whether any
listed exception applies are caller-established inputs. The model does not
decide anti-dumping duty liability or rates.
-/

namespace JapanTaxLaw.HotDipGalvanizedSteelScopeException

/-- `amount / total >= numerator / denominator`, with positive denominators. -/
def atLeastThreshold (amount total numerator denominator : Nat) : Bool :=
  decide (total > 0 && denominator > 0 && denominator * amount >= numerator * total)

/-- The tariff heading, coating and base-material gates plus composition rule.
Threshold fractions and classification facts are supplied by the caller. -/
def branchApplies
    (heading7225_92 heading7226_99 hotDipGalvanized otherAlloySteel : Bool)
    (boron manganese titanium total : Nat)
    (boronNum boronDen manganeseNum manganeseDen titaniumNum titaniumDen : Nat)
    (otherElementsBelowNoteThresholds excludedByListedSubitems : Bool) : Bool :=
  decide ((heading7225_92 || heading7226_99) && hotDipGalvanized && otherAlloySteel &&
    (atLeastThreshold boron total boronNum boronDen ||
     atLeastThreshold manganese total manganeseNum manganeseDen ||
     atLeastThreshold titanium total titaniumNum titaniumDen) &&
    otherElementsBelowNoteThresholds && !excludedByListedSubitems)

theorem at_least_exact_threshold : atLeastThreshold 10 100 1 10 = true := by decide
theorem at_least_below_threshold_false : atLeastThreshold 9 100 1 10 = false := by decide
theorem zero_total_false : atLeastThreshold 1 0 1 10 = false := by decide
theorem zero_threshold_denominator_false : atLeastThreshold 1 10 1 0 = false := by decide

end JapanTaxLaw.HotDipGalvanizedSteelScopeException
