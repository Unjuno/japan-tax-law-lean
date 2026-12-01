import JapanTaxLaw.InheritanceTaxArt32AnalogousCauseDelegation

/-!
# InheritanceTaxArt32AnalogousCauseDelegationSpec — independent spec

Law id: 325AC0000000073 (相続税法), revision from INVENTORY.
Art.32(1) item9 イ/ロ analogous cause DELEGATION 「イ及びロに類する事由として政令で定める事由」.
Normative unit: NORM|883148d90edf3fe071e3dc5012205b766888c9525a0ee25cf72b0cbda54a533b

The implementation uses a Bool identity; the spec states the gate as a Prop
equality, representationally distinct. Agreement is proved by cases in the
kernel. Axiom-free; no decide/simp/propext.

Not modelled: cabinet-order content, items イ/ロ content, legal correctness.
-/

namespace JapanTaxLaw.InheritanceTaxArt32AnalogousCauseDelegation

/-- Independent spec: the cause is designated by cabinet order. -/
def SpecInScope (b : Bool) : Prop :=
  b = true

/-- The implementation agrees with the spec. -/
theorem spec_agreement (b : Bool) : inScope b = true ↔ SpecInScope b := by
  cases b <;> rfl

end JapanTaxLaw.InheritanceTaxArt32AnalogousCauseDelegation
