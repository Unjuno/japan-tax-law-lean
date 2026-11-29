import JapanTaxLaw.PaymentDemandFiftyDays
import JapanTaxLaw.PaymentDemandFiftyDaysSpec

/-
# PaymentDemandFiftyDaysTests — law 334AC0000000147 art.32 の kernel-decided 検証

Pinned: law 334AC0000000147 / Article 32.
Coverage: 五十=50, inclusive boundary 49/50/51, impl/spec agreement.
-/

namespace JapanTaxLaw.PaymentDemandFiftyDays

example : dayLimit = 50 := by decide
example : within50 0 = true := by decide
example : within50 49 = true := by decide
example : within50 50 = true := by decide
example : within50 51 = false := by decide

example : dayLimit = specLimit := by decide
example : within50 49 = specWithin 49 := by decide
example : within50 50 = specWithin 50 := by decide
example : within50 51 = specWithin 51 := by decide

end JapanTaxLaw.PaymentDemandFiftyDays
