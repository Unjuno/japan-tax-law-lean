import JapanTaxLaw.TaxFinance

/-!
# FY1995BondRepaymentPlanCaption — STRUCTURE

Pinned law `408AC0000000002`, revision
`408AC0000000002_19960223_000000000000000`, Article 3.
Normative unit: `NORM|11b384f61140b1ae67fc7d53b04726c88d4ccd9f3c9098be84e48132472acdc4`.
Source path: `LawBody[1]/MainProvision/MainProvision[2]/Article:3/Article#3/ArticleCaption`.
Exact caption: 「（償還計画の国会への提出）」.

The scope is this caption's structural identity only. The submission duty in
Article 3's sentence is a separate unit, modeled elsewhere. Human legal review
remains pending.
-/

namespace JapanTaxLaw.FY1995BondRepaymentPlanCaption

inductive Caption : Type
  | repaymentPlanSubmissionToDiet
  deriving DecidableEq, Repr

def isRepaymentPlanCaption (caption : Caption) : Bool :=
  match caption with
  | Caption.repaymentPlanSubmissionToDiet => true

def sourceText : String := "（償還計画の国会への提出）"
def classify (text : String) : Bool := text == sourceText

theorem exact_caption_classifies : classify sourceText = true := rfl
theorem missing_parentheses_rejected : classify "償還計画の国会への提出" = false := by decide
theorem different_heading_rejected : classify "（特例公債の減債）" = false := by decide

end JapanTaxLaw.FY1995BondRepaymentPlanCaption
