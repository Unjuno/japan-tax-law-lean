import JapanTaxLaw.CustomsTariffArt9RefundException

/-!
# CustomsTariffArt9RefundExceptionSpec — independent typed specification

Pinned source identical to the implementation module (関税定率法 art.9(9)).
The paragraph numbers are restated as plain `Nat` literals read independently
from 「第六項」 and 「第一項」. The refund predicate is expressed as a nested
complementary conditional, so it does not reuse the implementation's boolean
operators or paragraph-match predicate.
-/

namespace JapanTaxLaw.CustomsTariffArt9RefundException

/-- Independent restatement of 「第六項」 and 「第一項」. -/
def specInvestigationParagraph : Nat := 6
def specMeasureParagraph : Nat := 1

/-- Independent paragraph comparison. -/
def specInvestigation (paragraph : Nat) : Bool :=
  if paragraph == specInvestigationParagraph then true else false

/-- Independent refund rule: investigation ended AND no paragraph-1 measure. -/
def specRefund (investigationEnded measureTaken : Bool) : Bool :=
  if investigationEnded then
    if measureTaken then false else true
  else false

example : specInvestigationParagraph = 6 := by decide
example : specMeasureParagraph = 1 := by decide
example : specInvestigation 5 = false := by decide
example : specInvestigation 6 = true := by decide
example : specInvestigation 7 = false := by decide
example : specRefund false false = false := by decide
example : specRefund true false = true := by decide
example : specRefund true true = false := by decide

/-- Kernel-decided agreement (finite, not universal). -/
def agreeCustomsTariffArt9RefundException : Bool :=
  let paragraphs := [0, 5, 6, 7, 12]
  let flags := [false, true]
  paragraphs.all fun p =>
    isInvestigationParagraph p == specInvestigation p &&
      flags.all fun i =>
        flags.all fun m =>
          refundRequired i m == specRefund i m

example : agreeCustomsTariffArt9RefundException = true := by decide

end JapanTaxLaw.CustomsTariffArt9RefundException
