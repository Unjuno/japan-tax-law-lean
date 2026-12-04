import JapanTaxLaw.TaxFinance

/-
# ApprovalDateRecorded — 不当廉売関税政令 第六条表（第十三条第一項ただし書の承認を受けた年月日）

Pinned source:
  Law id: 430CO0000000161
  Revision: 430CO0000000161_20190107_000000000000000
  sha256: 293bf05f58c2221ee51a9dddb76060f28d83f20285f6f88013cc613d28a43c7f
  Statutory article: 第六条 (attr.Num = "6"), table cell
  Normative unit id: NORM|c415e97a15612675904d8ac9742b17cdcdca829a1a8783572feb07516ecbbc4c

原文逐語（pinned, 一字一句改変なし, EXCEPTION, verbatim-unique in whole law）:
  「当該納税地につき法第十三条第一項ただし書の承認を受けた年月日」

Variable contract:
  `o : Option (Nat × Nat × Nat)` — whether a date (era-year, month, day) is
  recorded for the 第十三条第一項ただし書 approval at that tax office location
  (当該納税地); `none` = not recorded. `approvalDateRecorded` holds iff a
  date is present.

Scope: ONLY whether the approval-date cell is populated. The approval's own
substantive effect (article 13(1)-proviso) is NOT MODELLED here.

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.ApprovalDateRecorded

def approvalDateRecorded (o : Option (Nat × Nat × Nat)) : Bool :=
  match o with | some _ => true | none => false

theorem some_recorded (d : Nat × Nat × Nat) : approvalDateRecorded (some d) = true := by rfl
theorem none_not_recorded : approvalDateRecorded none = false := by decide

end JapanTaxLaw.ApprovalDateRecorded
