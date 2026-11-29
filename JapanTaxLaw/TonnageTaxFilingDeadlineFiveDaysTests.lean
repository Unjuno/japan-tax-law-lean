import JapanTaxLaw.TonnageTaxFilingDeadlineFiveDays
import JapanTaxLaw.TonnageTaxFilingDeadlineFiveDaysSpec

/-
# TonnageTaxFilingDeadlineFiveDaysTests — とん税法施行規則 5 の kernel-decided 検証

Pinned: law 332AC0000000037 / Article 5.
Coverage: 五=5, min-of-two-dates boundaries, impl/spec agreement.
-/

namespace JapanTaxLaw.TonnageTaxFilingDeadlineFiveDays

example : fiveDays = 5 := by decide
example : filingDeadline 12 10 = 12 := by decide
example : filingDeadline 15 10 = 15 := by decide
example : filingDeadline 16 10 = 15 := by decide

example : fiveDays = specDays := by decide
example : filingDeadline 12 10 = specDeadline 12 10 := by decide
example : filingDeadline 15 10 = specDeadline 15 10 := by decide
example : filingDeadline 16 10 = specDeadline 16 10 := by decide

end JapanTaxLaw.TonnageTaxFilingDeadlineFiveDays
