import JapanTaxLaw.TaxResearchCouncilQuorum

/-!
# TaxResearchCouncilQuorumSpec — independent spec for 税制調査会組織規則 art.7 §1

Scope declaration (explicit, enforced by scripts/ci/spec_scope_map.py):
  law id 425CO0000000025, art. 7 (第七条), one-third quorum slice only.

Pinned source: 税制調査会組織規則, revision 425CO0000000025_20221202_504CO0000000367,
原 文: 「調査会は、委員の三分の一以上が出席しなければ、会議を開き、議決することができない。」
Normative unit: NORM|4ac3abc57c3595aeb (quorum part).

Independence: this module writes its OWN formula `total >= 1 ∧ present * 3 >= total`
(reversed multiplication and an explicit positive guard). The implementation
identifier appears only in the universal bridge theorem `agreeQuorum`, never
inside a `spec*` definition.
-/
namespace JapanTaxLaw.TaxResearchCouncilQuorum

def specQuorum (present total : Nat) : Prop :=
  total >= 1 ∧ present * 3 >= total

theorem agreeQuorum (present total : Nat) : specQuorum present total ↔ quorumMet present total := by
  unfold specQuorum quorumMet
  constructor
  · intro h
    constructor
    · exact h.1
    · simpa [Nat.mul_comm] using h.2
  · intro h
    constructor
    · exact h.1
    · simpa [Nat.mul_comm] using h.2

example : specQuorum 1 3 := by unfold specQuorum; decide
example : ¬ specQuorum 1 4 := by unfold specQuorum; decide

end JapanTaxLaw.TaxResearchCouncilQuorum
