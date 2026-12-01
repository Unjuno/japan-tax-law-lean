import JapanTaxLaw.TaxFinance

/-!
# CustomsTariffArt9DietReport — 関税定率法 art.9(14) (措置をとったときの国会報告)

Pinned source:
  Law id: 143AC0000000054
  Revision: 143AC0000000054_20260601_508AC0000000005
  Enforcement: 2026-06-01

Normative unit: NORM|307b355ac1dde3fe173a21994c772a5fcdcfdd3e95ad49a572ee43dea45eff0d
Source path: LawBody[1]/MainProvision/MainProvision[19]/Article:9/Article#9/Paragraph#14/ParagraphSentence/Sentence#1
Verbatim unit: 「第一項、第三項又は第四項の規定による措置をとつたときは、内閣は、遅滞なく、その内容を国会に報告しなければならない。」

Reading (verbatim): when a measure under paragraph 1, 3 or 4 has been taken,
the Cabinet must report its content to the Diet without delay.
`takenParagraph` is a caller-established paragraph number.

Scope: only the set of triggering paragraphs and the report duty predicate.
The content of the measures, the report procedure and all other paragraphs are
NOT MODELLED. One computable slice, not an article- or law-level completion claim.
-/

namespace JapanTaxLaw.CustomsTariffArt9DietReport

/-- 「第一項、第三項又は第四項」 — triggering paragraphs. -/
def triggeringParagraphs : List Nat := [1, 3, 4]

/-- The report duty arises only for those paragraphs. -/
def reportRequired (takenParagraph : Nat) : Bool :=
  triggeringParagraphs.contains takenParagraph

example : triggeringParagraphs = [1, 3, 4] := by decide
example : reportRequired 0 = false := by decide
example : reportRequired 1 = true := by decide
example : reportRequired 2 = false := by decide
example : reportRequired 3 = true := by decide
example : reportRequired 4 = true := by decide
example : reportRequired 5 = false := by decide

end JapanTaxLaw.CustomsTariffArt9DietReport
