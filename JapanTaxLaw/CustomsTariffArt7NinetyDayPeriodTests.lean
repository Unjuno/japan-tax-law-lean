import JapanTaxLaw.CustomsTariffArt7NinetyDayPeriod
import JapanTaxLaw.CustomsTariffArt7NinetyDayPeriodSpec

/-!
# CustomsTariffArt7NinetyDayPeriodTests — kernel-decided regression checks

関税定率法 art.7(3)(2): period from the later of (provisional − 90 days,
violation day) up to but excluding the designation day. Every assertion is
kernel-decided; the enumerated grid is not presented as a universal proof.
-/

namespace JapanTaxLaw.CustomsTariffArt7NinetyDayPeriod

example : lookbackDays = 90 := by decide
example : specLookback = 90 := by decide
example : startDay 100 50 = 10 := by decide
example : startDay 89 50 = 50 := by decide
example : startDay 90 50 = 50 := by decide
example : startDay 91 50 = 50 := by decide
example : specStart 100 50 = 10 := by decide
example : inPeriod 9 100 50 100 = false := by decide
example : inPeriod 10 100 50 100 = true := by decide
example : inPeriod 99 100 50 100 = true := by decide
example : inPeriod 100 100 50 100 = false := by decide
example : specInPeriod 10 100 50 100 = true := by decide
example : 90 - 90 = 0 := by decide
example : agreeCustomsTariffArt7NinetyDayPeriod = true := by decide

end JapanTaxLaw.CustomsTariffArt7NinetyDayPeriod
