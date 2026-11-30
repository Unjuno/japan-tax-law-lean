import JapanTaxLaw.ForeignResidentBondCreditTenPercentSpec

/-!
# ForeignResidentBondCreditTenPercentTests — kernel-decided checks

Pinned: law 337CO0000000227 / art.17(1) item 1.
Coverage: 10/100 literal, proration, floor, saturation, zero denominator,
impl/spec agreement at representative and boundary inputs.
-/

namespace JapanTaxLaw.ForeignResidentBondCreditTenPercent

example : statutoryRateNum = 10 := by decide
example : statutoryRateDen = 100 := by decide
example : ratioApplied 100 1 2 = 50 := by decide
example : ratioApplied 101 1 2 = 50 := by decide
example : ratioApplied 100 0 2 = 0 := by decide
example : ratioApplied 100 1 0 = 0 := by decide
example : periodTax 100 1 2 = 5 := by decide
example : periodTax 99 1 1 = 9 := by decide
example : credit 100 100 1 2 = 45 := by decide
example : credit 100 100 2 2 = 90 := by decide
example : credit 0 100 4 2 = 0 := by decide
example : credit 100 100 1 0 = 0 := by decide
example : credit 100 100 0 2 = 0 := by decide

example : credit 100 100 1 2 = specCredit 100 100 1 2 := by decide
example : credit 101 99 3 7 = specCredit 101 99 3 7 := by decide
example : credit 100 100 1 0 = specCredit 100 100 1 0 := by decide
example : periodTax 99 1 1 = specRate 99 := by decide

end JapanTaxLaw.ForeignResidentBondCreditTenPercent
