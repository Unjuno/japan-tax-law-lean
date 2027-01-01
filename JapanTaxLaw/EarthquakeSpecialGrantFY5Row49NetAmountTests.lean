import JapanTaxLaw.EarthquakeSpecialGrantFY5Row49NetAmountSpec

namespace JapanTaxLaw.EarthquakeSpecialGrantFY5Row49NetAmount

example : residualGrantAmount 120 70 = 50 := by decide
example : residualGrantAmount 70 120 = 0 := by decide
example : residualGrantAmount 70 70 = 0 := by decide
example : residualGrantAmount 120 0 = 120 := by decide
example : residualGrantAmount 0 10 = 0 := by decide
example (a p : Nat) : residualGrantAmount a p = specResidualGrantAmount a p :=
  agreesWithSpec a p

end JapanTaxLaw.EarthquakeSpecialGrantFY5Row49NetAmount
