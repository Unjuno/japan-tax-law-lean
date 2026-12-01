import JapanTaxLaw.InheritanceTaxArt32AnalogousCauseDelegationSpec

/-!
# InheritanceTaxArt32AnalogousCauseDelegationTests — kernel-checked checks

Verifies DELEGATION 「イ及びロに類する事由として政令で定める事由」: designation gate and spec equivalence.
-/

namespace JapanTaxLaw.InheritanceTaxArt32AnalogousCauseDelegation

example : inScope true = true := designated_in_scope
example : inScope false = false := undesignated_out_of_scope
example : inScope true = true ↔ SpecInScope true := spec_agreement true
example : inScope false = true ↔ SpecInScope false := spec_agreement false

end JapanTaxLaw.InheritanceTaxArt32AnalogousCauseDelegation
