import JapanTaxLaw.AlcoholTaxArt39ApplicationMattersDelegationSpec

/-! Kernel-checked checks for DELEGATION 「前各項に定めるもののほか、これらの規定の適用に関し必要な事項は、政令で定める。」. -/
namespace JapanTaxLaw.AlcoholTaxArt39ApplicationMattersDelegation

example : inScope true = true := designated_in_scope
example : inScope false = false := undesignated_out_of_scope
example : inScope true = true ↔ SpecInScope true := spec_agreement true
example : inScope false = true ↔ SpecInScope false := spec_agreement false

end JapanTaxLaw.AlcoholTaxArt39ApplicationMattersDelegation
