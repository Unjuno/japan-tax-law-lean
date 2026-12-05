import JapanTaxLaw.IndirectShareRatioArt39_2

/-!
# Independent specification — 国税通則法施行令 art.39の2(2)

Pinned to law 337CO0000000135, revision
337CO0000000135_20260401_507CO0000000126, paragraph 2 sentence 1.
Exact normative ID: `NORM|230674f6f0a508eb34dfe01e6c65eba91541cc08dc583b35ff18351be914b60a`.
The source says to add the direct and indirect ratios before applying the
inclusive 50% test. The indirect ratio itself is defined in paragraph 3 and is
deliberately supplied by the caller here.
-/

namespace JapanTaxLaw.IndirectShareRatioArt39_2

/-- Independent restatement of the sum numerator, with the summands reversed. -/
def specCombinedNumerator (direct indirect : ShareRatio) : Nat :=
  indirect.numerator * direct.denominator +
    direct.numerator * indirect.denominator

/-- Independent common denominator for the paragraph 2 sum. -/
def specCombinedDenominator (direct indirect : ShareRatio) : Nat :=
  indirect.denominator * direct.denominator

/-- The source's sum-then-threshold rule as an independent cross-product check. -/
def specReachesFiftyPercent (direct indirect : ShareRatio) : Bool :=
  decide (2 * specCombinedNumerator direct indirect ≥
    specCombinedDenominator direct indirect)

theorem implementation_agrees_with_spec (direct indirect : ShareRatio) :
    reachesFiftyPercent direct indirect = specReachesFiftyPercent direct indirect := by
  unfold reachesFiftyPercent specReachesFiftyPercent
    combinedOwnershipNumerator combinedOwnershipDenominator
    specCombinedNumerator specCombinedDenominator
  rw [Nat.add_comm
    (direct.numerator * indirect.denominator)
    (indirect.numerator * direct.denominator)]
  rw [Nat.mul_comm direct.denominator indirect.denominator]

end JapanTaxLaw.IndirectShareRatioArt39_2
