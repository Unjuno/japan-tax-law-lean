import JapanTaxLaw.LocalTax72_48_2TwoMonthsWithin

/-
# LocalTax72_48_2TwoMonthsWithinSpec — independent spec for 地方税法 第七十二条の四十八の二 第二項 「二月以内」

Pinned source:
  Law id: 325AC0000000226; Revision: 325AC0000000226_20261101_508AC0000000002
  Raw snapshot: data/raw/325AC0000000226_20261101_508AC0000000002.law.json
  sha256: 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53
  Article title `第七十二条の四十八の二`; article Num 72_48_2; Paragraph#2; Sentence#2.
  Needle 「二月以内」 verbatim.

INDEPENDENT FORMULATION. `specInScope` uses its OWN statutory literal `2`
(二月) and `<=`, no implementation identifier (`inScope`, `inScopeBool`,
`threshold`) inside `def specInScope`, before the first `theorem ` marker.
Universal axiom-free bridge `agree_scope : inScope a ↔ specInScope a` by `rfl`
after unfolding; no `Classical.choice`, no `by_cases`, no `omega`.
以内 = INCLUSIVE <=. Not modelled: everything else in the clause.
-/

namespace JapanTaxLaw.LocalTax72_48_2TwoMonthsWithin

open JapanTaxLaw.TaxFinance

/-- Independent spec: 二月以内 = `months <= 2`. Statutory literal 二 = 2 only. -/
def specInScope (months : Nat) : Prop :=
  months <= 2

/-- Universal, kernel-checked, axiom-free bridge for every Nat. -/
theorem agree_scope (months : Nat) : inScope months ↔ specInScope months := by
  unfold inScope specInScope threshold
  rfl

-- Spec-local kernel-decided spot-checks (independent of the implementation).
example : specInScope 0 := by unfold specInScope; decide
example : specInScope 1 := by unfold specInScope; decide
example : specInScope 2 := by unfold specInScope; decide
example : ¬ specInScope 3 := by unfold specInScope; decide
example : specInScope 2 ↔ (2 <= 2) := by unfold specInScope; decide

end JapanTaxLaw.LocalTax72_48_2TwoMonthsWithin
