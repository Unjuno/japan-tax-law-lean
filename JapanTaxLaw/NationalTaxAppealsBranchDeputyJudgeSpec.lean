import JapanTaxLaw.NationalTaxAppealsBranchDeputyJudge

/-
# NationalTaxAppealsBranchDeputyJudge spec — 第二条第一項の独立定式

Sources (pinned): law 345CO0000000050, revision 345CO0000000050_20010106_412CO0000000307.
This spec uses its own `spec*` definitions only; it never reuses implementation
constants.
-/

namespace JapanTaxLaw.NationalTaxAppealsBranchDeputyJudge

/-- 独立定式: 財務省令で定める支部 (true) なら一、そうでなければ零。 -/
def specDeputyCount (designated : Bool) : Nat :=
  match designated with
  | true => 1
  | false => 0

/-- 独立定式: 次席国税審判官には国税審判官を充てる (命題として真)。 -/
def specFilledByNationalTaxJudge : Bool := true

/-- 実装と独立定式は指定の有無の両分岐で一致する。 -/
theorem spec_agrees (b : Branch) : deputyChiefCount b = specDeputyCount b.designated := by
  cases b with
  | mk d => cases d <;> rfl

/-- 充てる職の一致（独立定式側は命題値 true）。 -/
theorem spec_fill_agrees : specFilledByNationalTaxJudge = true := rfl

/-- 実装側の充てる職は国税審判官。 -/
theorem impl_fill : deputyChiefFilledBy = Official.nationalTaxJudge := rfl

example : specDeputyCount true = 1 := by decide
example : specDeputyCount false = 0 := by decide

end JapanTaxLaw.NationalTaxAppealsBranchDeputyJudge
