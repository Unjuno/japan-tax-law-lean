import JapanTaxLaw.LocalTax154SeatingAbove80Strict

/-
# LocalTax154SeatingAbove80StrictSpec — independent spec for 地方税法 第百五十四条 第一項 「乗車定員が八十人を超えるもの」

Pinned: law 325AC0000000226; revision 325AC0000000226_20261101_508AC0000000002
raw data/raw/325AC0000000226_20261101_508AC0000000002.law.json sha256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53
Article title `第百五十四条`; article Num 154; Paragraph#1; TableStruct; TableColumn; Sentence#1.
Needle 「乗車定員が八十人を超えるもの」 verbatim. Modelled literal 八十 = 80 only.

INDEPENDENT. `specInScope` own statutory literal `80` (八十人) and strict `>`
(超え), no impl identifier inside `def specInScope`, before first `theorem `.
Universal axiom-free bridge `agree_scope` by `rfl`; no `Classical.choice`, no `omega`.
Other table rows / adjacent 一・五,二・五,三・五,四・五 litre decimals NOT modelled.
-/

namespace JapanTaxLaw.LocalTax154SeatingAbove80Strict

open JapanTaxLaw.TaxFinance

/-- Independent spec: 八十人を超える = `persons > 80`. Statutory literal 八十 = 80 only. -/
def specInScope (persons : Nat) : Prop :=
  persons > 80

/-- Universal, kernel-checked, axiom-free bridge for every Nat. -/
theorem agree_scope (persons : Nat) : inScope persons ↔ specInScope persons := by
  unfold inScope specInScope threshold
  rfl

example : ¬ specInScope 0 := by unfold specInScope; decide
example : ¬ specInScope 80 := by unfold specInScope; decide
example : ¬ specInScope 79 := by unfold specInScope; decide
example : specInScope 81 := by unfold specInScope; decide
example : specInScope 81 ↔ (81 > 80) := by unfold specInScope; decide

end JapanTaxLaw.LocalTax154SeatingAbove80Strict
