import JapanTaxLaw.CustomsTariffArt9RefundException
import JapanTaxLaw.CustomsTariffArt9RefundExceptionSpec

/-!
# CustomsTariffArt9RefundExceptionTests — kernel-decided regression checks

関税定率法 art.9(9): refund required after paragraph-6 investigation ends,
unless a paragraph-1 measure was taken. Every assertion is kernel-decided;
the enumerated grid is not presented as a universal proof.
-/

namespace JapanTaxLaw.CustomsTariffArt9RefundException

example : investigationParagraph = 6 := by decide
example : measureParagraph = 1 := by decide
example : specInvestigationParagraph = 6 := by decide
example : isInvestigationParagraph 5 = false := by decide
example : isInvestigationParagraph 6 = true := by decide
example : isInvestigationParagraph 7 = false := by decide
example : refundRequired false false = false := by decide
example : refundRequired true false = true := by decide
example : refundRequired true true = false := by decide
example : specRefund false false = false := by decide
example : specRefund true false = true := by decide
example : specRefund true true = false := by decide
example : 6 - 6 = 0 := by decide
example : agreeCustomsTariffArt9RefundException = true := by decide

end JapanTaxLaw.CustomsTariffArt9RefundException
