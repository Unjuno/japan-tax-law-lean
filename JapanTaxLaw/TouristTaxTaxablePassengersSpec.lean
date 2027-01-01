import JapanTaxLaw.TouristTaxTaxablePassengers

/-
# TouristTaxTaxablePassengersSpec — 独立定式

The spec does NOT reuse the implementation's sequential subtraction. It groups
the signed deductions in one sum, a different surface form whose equality
must be proved, not assumed.

The only bridge is the universal, kernel-checked theorem
`agreeTaxablePassengers`, quantifying over EVERY Nat quadruple.
No `sorry`, `admit`, `axiom`, `by_cases` or `Classical.choice`.
-/

namespace JapanTaxLaw.TouristTaxTaxablePassengers

/-- 独立定式: 控除数を一つの符号付き合計として適用する。 -/
def specTaxablePassengers (i ro ha ni : Nat) : Int :=
  (i : Int) - ((ro : Int) + (ha : Int) + (ni : Int))

theorem agreeTaxablePassengers (i ro ha ni : Nat) :
    specTaxablePassengers i ro ha ni = taxablePassengers i ro ha ni := by
  unfold specTaxablePassengers taxablePassengers
  omega

/-- 独立仕様側の普遍的境界: 控除後の差は元の数を超えない。 -/
theorem specNeverExceedsTotal (i ro ha ni : Nat) :
    specTaxablePassengers i ro ha ni <= (i : Int) := by
  have hro : 0 ≤ (ro : Int) := Int.natCast_nonneg ro
  have hha : 0 ≤ (ha : Int) := Int.natCast_nonneg ha
  have hni : 0 ≤ (ni : Int) := Int.natCast_nonneg ni
  unfold specTaxablePassengers
  omega

end JapanTaxLaw.TouristTaxTaxablePassengers
