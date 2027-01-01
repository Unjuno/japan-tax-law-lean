import JapanTaxLaw.TaxFinance

/-!
# FixedAssetEvalSupplementaryCaption — STRUCTURE

Pinned source: law `328M50000002091`, revision
`328M50000002091_20240425_506M60000008045`, supplementary provision Article 1.
Normative unit: `NORM|14210336e28b1434c0c5addbaca9f0a4d9735342fe10be09011167f8b00cdcfe`.
Source path: `LawBody[18]/SupplProvision/SupplProvision[1]/Article:1/Article#1/ArticleCaption`.
Exact caption: 「（施行期日）」.

This finite structural model classifies only the exact caption. It says nothing
about the separate commencement sentence or its legal effect. Human legal review
remains pending.
-/

namespace JapanTaxLaw.FixedAssetEvalSupplementaryCaption

inductive Caption where
  | enforcementDate
  deriving DecidableEq, Repr

def sourceText : String := "（施行期日）"

def classify (text : String) : Option Caption :=
  if text = sourceText then some Caption.enforcementDate else none

theorem exact_caption_classifies : classify sourceText = some Caption.enforcementDate := by
  simp [classify]

theorem near_miss_without_parentheses : classify "施行期日" = none := by
  simp [classify, sourceText]

theorem near_miss_other_heading : classify "（施行日）" = none := by
  simp [classify, sourceText]

end JapanTaxLaw.FixedAssetEvalSupplementaryCaption
