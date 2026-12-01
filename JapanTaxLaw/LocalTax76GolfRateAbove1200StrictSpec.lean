import JapanTaxLaw.LocalTax76GolfRateAbove1200Strict

/-
# LocalTax76GolfRateAbove1200StrictSpec — independent spec for 地方税法 第七十六条 第二項 「千二百円を超える」

Pinned: law 325AC0000000226; revision 325AC0000000226_20261101_508AC0000000002
raw data/raw/325AC0000000226_20261101_508AC0000000002.law.json sha256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53
Article title `第七十六条`; article Num 76; Paragraph#2; Sentence#1. Needle 「千二百円を超える」.

INDEPENDENT. `specInScope` own statutory literal `1200` (千二百円) and strict `>`
(超え), no impl identifier inside `def specInScope`, before first `theorem `.
Universal axiom-free bridge `agree_scope` by `rfl`; no `Classical.choice`, no `omega`.
NOT modelled: 百分の二 proviso (no rate-ratio literal), others.
-/

namespace JapanTaxLaw.LocalTax76GolfRateAbove1200Strict

open JapanTaxLaw.TaxFinance

/-- Independent spec: 千二百円を超える = `rate > 1200`. Statutory literal 千二百 = 1200 only. -/
def specInScope (rate : Nat) : Prop :=
  rate > 1200

/-- Universal, kernel-checked, axiom-free bridge for every Nat. -/
theorem agree_scope (rate : Nat) : inScope rate ↔ specInScope rate := by
  unfold inScope specInScope threshold
  rfl

example : ¬ specInScope 0 := by unfold specInScope; decide
example : ¬ specInScope 1200 := by unfold specInScope; decide
example : ¬ specInScope 1199 := by unfold specInScope; decide
example : specInScope 1201 := by unfold specInScope; decide
example : specInScope 1201 ↔ (1201 > 1200) := by unfold specInScope; decide

end JapanTaxLaw.LocalTax76GolfRateAbove1200Strict
