import JapanTaxLaw.LocalTax34LifeInsuranceAbove70000Strict

/-
# LocalTax34LifeInsuranceAbove70000StrictSpec — independent spec for 地方税法 第三十四条 第一項 第五号 「七万円を超える」

Pinned: law 325AC0000000226; revision 325AC0000000226_20261101_508AC0000000002
raw data/raw/325AC0000000226_20261101_508AC0000000002.law.json sha256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53
Article title `第三十四条`; article Num 34; Paragraph#1; Item#5; Column#2; Sentence#1.
Needle 「七万円を超える」 verbatim. Modelled literal 七万 = 70000 only.

INDEPENDENT. `specInScope` own statutory literal `70000` (七万円) and strict `>`
(超え), no impl identifier inside `def specInScope`, before first `theorem `.
Universal axiom-free bridge `agree_scope` by `rfl`; no `Classical.choice`, no `omega`.
The capped 七万 after 場合には and the イ/ロ/ハ sub-items are NOT modelled.
-/

namespace JapanTaxLaw.LocalTax34LifeInsuranceAbove70000Strict

open JapanTaxLaw.TaxFinance

/-- Independent spec: 七万円を超える = `yen > 70000`. Statutory literal 七万 = 70000 only. -/
def specInScope (yen : Nat) : Prop :=
  yen > 70000

/-- Universal, kernel-checked, axiom-free bridge for every Nat. -/
theorem agree_scope (yen : Nat) : inScope yen ↔ specInScope yen := by
  unfold inScope specInScope threshold
  rfl

example : ¬ specInScope 0 := by unfold specInScope; decide
example : ¬ specInScope 70000 := by unfold specInScope; decide
example : ¬ specInScope 69999 := by unfold specInScope; decide
example : specInScope 70001 := by unfold specInScope; decide
example : specInScope 70001 ↔ (70001 > 70000) := by unfold specInScope; decide

end JapanTaxLaw.LocalTax34LifeInsuranceAbove70000Strict
