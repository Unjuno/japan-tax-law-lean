import JapanTaxLaw.TaxFinance

/-
# DelegatedEnforcementWithinThreeMonths — 口蹄疫特例法 附則第一条（公布後三月以内の政令施行日）bounded L4 モデル

Sources (pinned):
  Law id: 422AC1000000050
  Law title: 平成二十二年四月以降において発生が確認された口蹄疫に起因して生じた事態に対処するための手当金等についての所得税及び法人税の臨時特例に関する法律
  Revision: 422AC1000000050_20110701_423AC0000000016
  Raw snapshot: data/raw/422AC1000000050_20110701_423AC0000000016.law.json
  Raw SHA-256: 1b7e343b06e305a7e494f501aac926f9a2153a35ad06fcf8ee0dca7c64da17ab
  Exact source_path:
  LawBody[3]/SupplProvision/SupplProvision[1]/Article:1/Article#1/Paragraph#1/ParagraphSentence/Sentence#1
  Normative unit id: NORM|8fe27993461f995a934830d4e49a6b502b64fad51f60c92499888031170e7d8d

Pinned 原文逐語 (scoped: 附則第一条第一項第一文):
  「この法律は、公布の日から起算して三月を超えない範囲内において政令で定める日から施行する。」

Variable contract:
  months : Nat = 三 = 3 (the statutory upper bound of the window, in months,
    INCLUSIVE);
  elapsed : Nat = 公布の日から起算して経過した月数 (unit: 月);
  withinMonths elapsed = decide (elapsed ≤ months) : Bool
    = true iff the elapsed month count lies within the three-month window;
  delegated : Option Nat = the enforcement date fixed by 政令 (as a month
    count), if one has been designated;
  enforced delegated = delegated.isSome : Bool
    = true iff a 政令-delegated enforcement date exists.
  三月を超えない = elapsed ≤ 3, INCLUSIVE at 3: month 3 is permitted, month 4
  is not.

Scope: ONLY the delegation to 政令 and the three-month statutory window as a
month-count predicate; the calendar computation of the period
(民法の期間計算・起算日不算入等), the actually designated date and the
substantive provisions are NOT MODELLED.
LEGAL_REVIEW_PENDING (not a legal opinion).

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.DelegatedEnforcementWithinThreeMonths

/-- 三月: the statutory upper bound of the window, in months (INCLUSIVE). -/
def months : Nat := 3

/-- 三月を超えない範囲内: decidable membership of an elapsed month count. -/
def withinMonths (elapsed : Nat) : Bool := decide (elapsed ≤ months)

/-- 政令で定める日: true iff a delegated enforcement date exists. -/
def enforced (delegated : Option Nat) : Bool := delegated.isSome

theorem months_value : months = 3 := rfl
theorem withinMonths_3 : withinMonths 3 = true := by decide
theorem withinMonths_4 : withinMonths 4 = false := by decide
theorem enforced_none : enforced none = false := by decide
theorem enforced_some (m : Nat) : enforced (some m) = true := rfl

end JapanTaxLaw.DelegatedEnforcementWithinThreeMonths
