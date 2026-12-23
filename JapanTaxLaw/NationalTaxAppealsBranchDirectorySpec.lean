import JapanTaxLaw.NationalTaxAppealsBranchDirectory

/-
# NationalTaxAppealsBranchDirectory spec — 第一条の独立定式

Sources (pinned): law 345M50000040017, revision 345M50000040017_20260710_508M60000040048.
Only `spec*` definitions are used below; implementation constants are not reused.
-/

namespace JapanTaxLaw.NationalTaxAppealsBranchDirectory

/-- 独立定式: 規律対象の三項目。 -/
def specFieldNames : List String := ["名称", "位置", "管轄区域"]

/-- 独立定式: 別表の抽象表現（内容は本モデル外）。 -/
def specTable (_ : Branch) : Option Info := none

/-- 独立定式: 名称・位置・管轄区域は別表のとおり。 -/
def specBranchInfo (b : Branch) : Option Info := specTable b

/-- 独立定式: 別表記載がある場合の項目数。 -/
def specInfoFieldCount (b : Branch) : Nat :=
  match specTable b with
  | some _ => specFieldNames.length
  | none => 0

/-- 三項目の一致。 -/
theorem spec_fields_agree : fieldNames = specFieldNames := rfl

/-- 別表参照の一致。 -/
theorem spec_info_agrees (b : Branch) : branchInfo b = specBranchInfo b := rfl

/-- 項目数の一致。 -/
theorem spec_count_agrees (b : Branch) : infoFieldCount b = specInfoFieldCount b := rfl

end JapanTaxLaw.NationalTaxAppealsBranchDirectory
