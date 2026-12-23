import JapanTaxLaw.TaxFinance

/-
# NationalTaxAppealsBranchDirectory — 国税不服審判所組織規則 第一条

Pinned source:
  Law id: 345M50000040017 (国税不服審判所組織規則)
  Revision: 345M50000040017_20260710_508M60000040048
  Raw snapshot: data/raw/345M50000040017_20260710_508M60000040048.law.json
  Exact source_path:
  LawBody[2]/MainProvision/MainProvision[0]/Article:1/Article#1/Paragraph#1/ParagraphSentence/Sentence#1
  Normative unit: NORM|a11280c637a5ae6f1fc4d92f686be23e45f97cdb3ab9664aca6828809dedc5a3
  SHA-256 (raw bytes): 6b4d77c1f3a0d232fe64d6a171e0b30dcaac7edde25c0d910227f559c2a4b221

Verbatim 原文 needle, scoped to Article 1:
  「国税不服審判所の支部（以下「支部」という。）の名称、位置及び管轄区域は、別表のとおりとする。」

Variable contract:
  `Branch.id : Nat` identifies a branch. `Info` holds 名称 / 位置 / 管轄区域.
  `table b : Option Info` is the 別表 entry for b; its CONTENTS are NOT MODELLED
  (the implementation leaves it empty, so no entry is claimed).
  `branchInfo b = table b`: all three fields are fixed together by the table.
  `fieldNames` lists the three regulated fields; `infoFieldCount` counts them
  for a branch that has a table entry.

Scope: ONLY the delegation 「別表のとおり」 and the joint determination of the
three fields. The 別表 contents, the substantive organisation of the office and
any jurisdiction dispute are NOT MODELLED.
LEGAL_REVIEW_PENDING: this is not a legal opinion.

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.NationalTaxAppealsBranchDirectory

/-- 支部（識別子のみ）。 -/
structure Branch where
  id : Nat
  deriving DecidableEq, Repr

/-- 名称・位置・管轄区域。 -/
structure Info where
  name : String
  location : String
  jurisdiction : String
  deriving DecidableEq, Repr

/-- 別表（内容は NOT MODELLED のため空）。 -/
def table (_ : Branch) : Option Info := none

/-- 支部の名称・位置・管轄区域は別表のとおり。 -/
def branchInfo (b : Branch) : Option Info := table b

/-- 規律対象の三項目。 -/
def fieldNames : List String := ["名称", "位置", "管轄区域"]

/-- 別表に記載がある場合の項目数。 -/
def infoFieldCount (b : Branch) : Nat :=
  match table b with
  | some _ => fieldNames.length
  | none => 0

/-- 三項目は別表により一括で定まる。 -/
theorem info_is_table (b : Branch) : branchInfo b = table b := rfl

/-- 別表に記載がなければ項目なし。 -/
theorem no_table_no_fields (b : Branch) : infoFieldCount b = 0 := rfl

end JapanTaxLaw.NationalTaxAppealsBranchDirectory
