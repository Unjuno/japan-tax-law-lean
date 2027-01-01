import JapanTaxLaw.TaxFinance

/-! FY2023 earthquake reconstruction special grant, ministerial ordinance art.2,
table item 49 / cell 1, law 505M60000008043 revision 505M60000008043_20240426_506M60000008046.
Exact normative unit NORM|2290b2cbd01b84f844fb49373c3d12f99f54a714e9332e2cb132f733d7861429.
Only the nonnegative residual formula is modeled; surveyed values and historical
included amounts are caller-established. -/

namespace JapanTaxLaw.EarthquakeSpecialGrantFY5Row49NetAmount

def residualGrantAmount (calculatedAggregate includedPriorAmount : Nat) : Nat :=
  calculatedAggregate - includedPriorAmount

theorem positive_residual : residualGrantAmount 120 70 = 50 := by decide
theorem negative_residual_floors_zero : residualGrantAmount 70 120 = 0 := by decide
theorem equal_amount_floors_zero : residualGrantAmount 70 70 = 0 := by decide

end JapanTaxLaw.EarthquakeSpecialGrantFY5Row49NetAmount
