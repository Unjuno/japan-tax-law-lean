import JapanTaxLaw.InheritanceGiftTaxRateBracket10M15M

/-!
# InheritanceGiftTaxRateBracket10M15MSpec — independent spec for 相続税法 第二十一条の七(1)

Law id: 325AC0000000073 (相続税法, Act), revision 325AC0000000073_20260401_506AC0000000008
Article: 第二十一条の七(1) — 贈与税 税率表 upper column, (¥10,000,000, ¥15,000,000]
Normative unit: NORM|ea52192b370dfc9fb140a8fd3bce79fc75c7f620238385eeaff1a960ed9db653

The implementation uses implementation constants with `<`/`≤`. This spec
declares its own literal boundaries and uses the equivalent successor form
`Nat.succ specLowerBoundaryYen ≤ amount`; it does not refer to any implementation
definition. Kernel proves equivalence for ALL amounts, axiom-free.

Boundaries: ¥10,000,000 excluded (を超え strict); ¥15,000,000 included (以下).

Not modelled: paired rate, other brackets, deduction rules, other articles.
-/

namespace JapanTaxLaw.InheritanceGiftTaxRateBracket10M15M

open JapanTaxLaw.TaxFinance

/-- Independent lower boundary transcribed from 「千万円」. -/
def specLowerBoundaryYen : Money := 10_000_000

/-- Independent upper boundary transcribed from 「千五百万円」. -/
def specUpperBoundaryYen : Money := 15_000_000

/-- Independent spec: successor form of the strict lower bound plus inclusive upper. -/
def specInBracket (amount : Money) : Prop :=
  Nat.succ specLowerBoundaryYen ≤ amount ∧ amount ≤ specUpperBoundaryYen

/-- Equivalence for all amounts. Universal, axiom-free. -/
theorem agree_in_bracket (amount : Money) :
    inBracket amount ↔ specInBracket amount := by
  unfold inBracket specInBracket
  constructor
  · intro h
    exact ⟨Nat.succ_le_of_lt h.1, h.2⟩
  · intro h
    exact ⟨Nat.lt_of_succ_le h.1, h.2⟩

/-- ¥10,000,000 excluded (を超え strict). -/
theorem at_lower : ¬ inBracket 10_000_000 := by
  unfold inBracket lowerExclusiveYen upperInclusiveYen
  decide

/-- ¥10,000,001 qualifies. -/
theorem above_lower : inBracket 10_000_001 := by
  unfold inBracket lowerExclusiveYen upperInclusiveYen
  decide

/-- ¥15,000,000 included (以下). -/
theorem at_upper : inBracket 15_000_000 := by
  unfold inBracket lowerExclusiveYen upperInclusiveYen
  decide

/-- ¥15,000,001 fails. -/
theorem above_upper : ¬ inBracket 15_000_001 := by
  unfold inBracket lowerExclusiveYen upperInclusiveYen
  decide

end JapanTaxLaw.InheritanceGiftTaxRateBracket10M15M
