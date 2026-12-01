import JapanTaxLaw.LocalTax59AppealWithin30Days

/-
# LocalTax59AppealWithin30DaysSpec — independent spec for 地方税法 第五十九条 第六項 「三十日以内」

Pinned: law 325AC0000000226; revision 325AC0000000226_20261101_508AC0000000002
raw data/raw/325AC0000000226_20261101_508AC0000000002.law.json sha256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53
Article title `第五十九条`; article Num 59; Paragraph#6; Sentence#1. Needle 「三十日以内」.

INDEPENDENT. `specInScope` own statutory literal `30` (三十日) and `<=`, no impl
identifier inside `def specInScope`, before first `theorem `. Universal
axiom-free bridge `agree_scope` by `rfl`; no `Classical.choice`, no `omega`.
以内 = INCLUSIVE. NOT modelled: 第二項, 違法, 出訴 procedure, others.
-/

namespace JapanTaxLaw.LocalTax59AppealWithin30Days

open JapanTaxLaw.TaxFinance

/-- Independent spec: 三十日以内 = `days <= 30`. Statutory literal 三十 = 30 only. -/
def specInScope (days : Nat) : Prop :=
  days <= 30

/-- Universal, kernel-checked, axiom-free bridge for every Nat. -/
theorem agree_scope (days : Nat) : inScope days ↔ specInScope days := by
  unfold inScope specInScope threshold
  rfl

example : specInScope 0 := by unfold specInScope; decide
example : specInScope 29 := by unfold specInScope; decide
example : specInScope 30 := by unfold specInScope; decide
example : ¬ specInScope 31 := by unfold specInScope; decide
example : specInScope 30 ↔ (30 <= 30) := by unfold specInScope; decide

end JapanTaxLaw.LocalTax59AppealWithin30Days
