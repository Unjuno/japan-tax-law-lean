import JapanTaxLaw.TaxFinance

/-!
# CustomsTariffArt9RefundException — 関税定率法 art.9(9) (調査終了後の還付例外)

Pinned source:
  Law id: 143AC0000000054
  Revision: 143AC0000000054_20260601_508AC0000000005
  Enforcement: 2026-06-01

Normative unit: NORM|9c2dfc103753fd8caa5266f31762022270587e30b043841dd96199cbad73ef21
Source path: LawBody[1]/MainProvision/MainProvision[19]/Article:9/Article#9/Paragraph#9/ParagraphSentence/Sentence#1
Verbatim unit: 「政府は、第六項の調査が終了したときは、第一項の規定による措置をとる場合を除き、前項の規定により課された関税を速やかに還付しなければならない。」

Reading (verbatim): when the paragraph-6 investigation has ended, the
government must promptly refund the customs duty imposed under the preceding
paragraph, except when a measure under paragraph 1 has been taken.
`investigationEnded` and `measureTakenUnderPara1` are caller-established Bools.

Scope: only this refund-trigger predicate and the two paragraph references.
The investigation procedure, the measures themselves, the refund amount and
all other paragraphs are NOT MODELLED. One computable slice, not an
article- or law-level completion claim.
-/

namespace JapanTaxLaw.CustomsTariffArt9RefundException

/-- 「第六項」 and 「第一項」 paragraph numbers. -/
def investigationParagraph : Nat := 6
def measureParagraph : Nat := 1

/-- 第六項の調査が終了したか. -/
def isInvestigationParagraph (paragraph : Nat) : Bool :=
  paragraph == investigationParagraph

/-- 第一項の措置をとる場合を除き、還付義務が生じる. -/
def refundRequired (investigationEnded measureTakenUnderPara1 : Bool) : Bool :=
  investigationEnded && !measureTakenUnderPara1

example : investigationParagraph = 6 := by decide
example : measureParagraph = 1 := by decide
example : isInvestigationParagraph 5 = false := by decide
example : isInvestigationParagraph 6 = true := by decide
example : isInvestigationParagraph 7 = false := by decide
example : refundRequired false false = false := by decide
example : refundRequired true false = true := by decide
example : refundRequired true true = false := by decide

end JapanTaxLaw.CustomsTariffArt9RefundException
