import JapanTaxLaw.LocalTaxArt20_3CompensationWithinThirtyDays
import JapanTaxLaw.LocalTaxArt20_3CompensationWithinThirtyDaysSpec

/-!
# LocalTaxArt20_3CompensationWithinThirtyDaysTests — kernel-decided regression checks

地方税法 art.20の3(3)（三十日以内の補償, inclusive ≤30）. The categories
zero / small_input / threshold_below / threshold_at / threshold_above are
exercised. Every assertion is kernel-decided; no finite grid is presented as
a universal proof. LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.LocalTaxArt20_3CompensationWithinThirtyDays

example : deadlineDays = 30 := by decide
example : deadlineDays = specElapsedDayLimit := by decide
example : withinDeadline 0 = true := by decide
example : withinDeadline 1 = true := by decide
example : withinDeadline 29 = true := by decide
example : withinDeadline 30 = true := by decide
example : withinDeadline 31 = false := by decide
example : specDeadlineSatisfied 0 = true := by decide
example : specDeadlineSatisfied 29 = true := by decide
example : specDeadlineSatisfied 30 = true := by decide
example : specDeadlineSatisfied 31 = false := by decide
example : agreeLocalTaxArt20_3CompensationWithinThirtyDays = true := by decide

end JapanTaxLaw.LocalTaxArt20_3CompensationWithinThirtyDays
