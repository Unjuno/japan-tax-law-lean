import JapanTaxLaw.InheritanceTaxArt48_2SpecifiedGoodsMattersDelegationSpec

/-! Kernel-checked checks for DELEGATION 「前各項に定めるもののほか、特定物納に関し必要な事項は、政令で定める。」. -/
namespace JapanTaxLaw.InheritanceTaxArt48_2SpecifiedGoodsMattersDelegation

example : inScope true = true := designated_in_scope
example : inScope false = false := undesignated_out_of_scope
example : inScope true = true ↔ SpecInScope true := spec_agreement true
example : inScope false = true ↔ SpecInScope false := spec_agreement false

end JapanTaxLaw.InheritanceTaxArt48_2SpecifiedGoodsMattersDelegation
