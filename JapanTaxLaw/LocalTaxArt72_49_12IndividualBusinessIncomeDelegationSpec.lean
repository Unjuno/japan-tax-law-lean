import JapanTaxLaw.LocalTaxArt72_49_12IndividualBusinessIncomeDelegation

/-! Independent spec: the designation gate as a Prop equality, representationally
distinct from the Bool identity. Agreement is proved by cases in the kernel.
Axiom-free; no decide/simp/propext. Cabinet-order content NOT MODELLED. -/
namespace JapanTaxLaw.LocalTaxArt72_49_12IndividualBusinessIncomeDelegation

/-- Independent spec: prescribed by cabinet order. -/
def SpecInScope (b : Bool) : Prop :=
  b = true

/-- The implementation agrees with the spec. -/
theorem spec_agreement (b : Bool) : inScope b = true ↔ SpecInScope b := by
  cases b <;> rfl

end JapanTaxLaw.LocalTaxArt72_49_12IndividualBusinessIncomeDelegation
