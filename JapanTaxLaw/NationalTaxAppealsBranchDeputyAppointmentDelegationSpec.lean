import JapanTaxLaw.NationalTaxAppealsBranchDeputyAppointmentDelegation

/-!
# NationalTaxAppealsBranchDeputyAppointmentDelegationSpec — independent spec, Article 2

Law id: 345CO0000000050 国税不服審判所組織令, revision 345CO0000000050_20010106_412CO0000000307.
Art.2 DELEGATION 「国税不服審判所の支部（以下「支部」という。）のうち財務省令で定めるものに、次席国税審判官各一人を置き、国税審判官をもつてこれに充てる。」.
Normative unit: NORM|35a13101d938c5a9c05255d24d04e44109960098179da222845b9be835da34e7.

Independent source-reading: `ordinanceDesignated` caller-established; designated branches get `deputyCount=1`;
`filledWithNationalTaxJudge=true`. Implementation Bool conjunction agrees with Prop conjunction. Not derived from implementation.
Axiom-free kernel proof. No `sorry`, `admit`, `Classical.choice`, `propext`, `Quot.sound`.
Not modelled: which branches are designated, ordinance contents, legal correctness; human review pending.
-/

namespace JapanTaxLaw.NationalTaxAppealsBranchDeputyAppointmentDelegation

/-- Independent spec, representationally distinct from Bool implementation. -/
def specCompliant (ordinanceDesignated : Bool) (deputyCount : Nat) (filledWithNationalTaxJudge : Bool) : Prop :=
  ordinanceDesignated = true ∧ deputyCount = 1 ∧ filledWithNationalTaxJudge = true

/-- Kernel-checked agreement between implementation and independent spec. -/
theorem spec_agreement (ordinanceDesignated : Bool) (deputyCount : Nat) (filledWithNationalTaxJudge : Bool) :
    appointedForDesignatedBranch ordinanceDesignated deputyCount filledWithNationalTaxJudge = true ↔
      specCompliant ordinanceDesignated deputyCount filledWithNationalTaxJudge := by
  constructor
  · intro h
    change (ordinanceDesignated && (deputyCount == 1) && filledWithNationalTaxJudge) = true at h
    cases ordinanceDesignated with
    | false => exact Bool.noConfusion h
    | true =>
      cases filledWithNationalTaxJudge with
      | false =>
        rw [Bool.and_false] at h
        exact Bool.noConfusion h
      | true =>
        cases hB : (deputyCount == 1) with
        | false =>
          rw [hB, Bool.and_false] at h
          exact Bool.noConfusion h
        | true =>
          exact ⟨rfl, Nat.eq_of_beq_eq_true hB, rfl⟩
  · intro h
    have hB : (deputyCount == 1) = true := by
      cases h.2.1
      rfl
    rw [appointedForDesignatedBranch, h.1, hB, h.2.2]
    rfl

end JapanTaxLaw.NationalTaxAppealsBranchDeputyAppointmentDelegation
