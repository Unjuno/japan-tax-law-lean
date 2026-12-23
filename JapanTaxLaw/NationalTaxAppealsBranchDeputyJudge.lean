import JapanTaxLaw.TaxFinance

/-
# NationalTaxAppealsBranchDeputyJudge — 国税不服審判所組織令 第二条第一項

Pinned source:
  Law id: 345CO0000000050 (国税不服審判所組織令)
  Revision: 345CO0000000050_20010106_412CO0000000307
  Raw snapshot: data/raw/345CO0000000050_20010106_412CO0000000307.law.json
  Exact source_path:
  LawBody[2]/MainProvision/MainProvision[1]/Article:2/Article#2/Paragraph#1/ParagraphSentence/Sentence
  Normative unit: NORM|35a13101d938c5a9c05255d24d04e44109960098179da222845b9be835da34e7
  SHA-256 (raw bytes): 1084c2d40d7dd4535dfdd548819a261dfcf33d50952ab927b2b5db95345cc6da

Verbatim 原文 needle, scoped to Article 2 / Paragraph 1:
  「国税不服審判所の支部（以下「支部」という。）のうち財務省令で定めるものに、次席国税審判官各一人を置き、国税審判官をもつてこれに充てる。」

Variable contract:
  `Branch.designated` records whether the branch is one 財務省令で定める
  (the designation itself is delegated to 財務省令).
  `deputyChiefCount b` = 1 for a designated branch (各一人), 0 otherwise.
  `deputyChiefFilledBy` = 国税審判官 (国税審判官をもつてこれに充てる).

Scope: ONLY Paragraph 1 of Article 2: the designation is delegated to 財務省令
(DELEGATION / CONDITION), a designated branch has exactly one 次席国税審判官,
and the post is filled by a 国税審判官. Paragraph 2 (duties), the substantive
organisation of the appeals office and appointment procedures are NOT MODELLED.
LEGAL_REVIEW_PENDING: this is not a legal opinion.

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.NationalTaxAppealsBranchDeputyJudge

/-- 支部のうち財務省令で定めるものか (指定は財務省令への委任)。 -/
structure Branch where
  designated : Bool
  deriving DecidableEq, Repr

/-- 指定支部には次席国税審判官を各一人置く (各一人 = 1)、それ以外は 0。 -/
def deputyChiefCount (b : Branch) : Nat :=
  if b.designated then 1 else 0

/-- 指定支部の合計数（各支部一人の合計）。 -/
def deputyChiefCounts (branches : List Branch) : Nat :=
  (branches.filter (fun b => b.designated)).length

/-- 空なら零。 -/
theorem counts_nil : deputyChiefCounts [] = 0 := rfl

/-- 国税審判所の職。 -/
inductive Official
  | nationalTaxJudge
  deriving DecidableEq, Repr

/-- 次席国税審判官の職は国税審判官をもって充てる。 -/
def deputyChiefFilledBy : Official := Official.nationalTaxJudge

/-- 指定支部では各一人。 -/
theorem count_designated : deputyChiefCount ⟨true⟩ = 1 := rfl

/-- 非指定支部では置かない。 -/
theorem count_not_designated : deputyChiefCount ⟨false⟩ = 0 := rfl

/-- 充てる職は国税審判官。 -/
theorem filled_by_national_tax_judge : deputyChiefFilledBy = Official.nationalTaxJudge := rfl

end JapanTaxLaw.NationalTaxAppealsBranchDeputyJudge
