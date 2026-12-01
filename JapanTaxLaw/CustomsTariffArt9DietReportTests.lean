import JapanTaxLaw.CustomsTariffArt9DietReport
import JapanTaxLaw.CustomsTariffArt9DietReportSpec

/-!
# CustomsTariffArt9DietReportTests — kernel-decided regression checks

関税定率法 art.9(14): report duty triggered by paragraphs 1, 3 or 4 only. Every
assertion is kernel-decided; the enumerated grid is not presented as a universal proof.
-/

namespace JapanTaxLaw.CustomsTariffArt9DietReport

example : triggeringParagraphs = [1, 3, 4] := by decide
example : specFirst = 1 := by decide
example : specThird = 3 := by decide
example : specFourth = 4 := by decide
example : reportRequired 0 = false := by decide
example : reportRequired 1 = true := by decide
example : reportRequired 2 = false := by decide
example : reportRequired 3 = true := by decide
example : reportRequired 4 = true := by decide
example : reportRequired 5 = false := by decide
example : specReport 2 = false := by decide
example : specReport 3 = true := by decide
example : specReport 5 = false := by decide
example : 4 - 4 = 0 := by decide
example : agreeCustomsTariffArt9DietReport = true := by decide

end JapanTaxLaw.CustomsTariffArt9DietReport
