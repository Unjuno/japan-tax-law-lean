import JapanTaxLaw.ResidualPeriodUpToTen
import JapanTaxLaw.ResidualPeriodUpToTenSpec

/-!
# ResidualPeriodUpToTenTests — kernel-decided regression checks

相続税法 art.23（残存期間が十年以下のもの, inclusive）. The categories
zero / small_input / threshold_below / threshold_at / threshold_above are
exercised. Every assertion is kernel-decided; no finite grid is presented as
a universal proof. LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.ResidualPeriodUpToTen

example : limitYears = 10 := by decide
example : limitYears = specLimit := by decide
example : withinLimit 0 = true := by decide
example : withinLimit 9 = true := by decide
example : withinLimit 10 = true := by decide
example : withinLimit 11 = false := by decide
example : specWithin 0 = true := by decide
example : specWithin 9 = true := by decide
example : specWithin 10 = true := by decide
example : specWithin 11 = false := by decide
example : agreeResidualPeriodUpToTen = true := by decide

end JapanTaxLaw.ResidualPeriodUpToTen
