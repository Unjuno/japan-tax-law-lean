import JapanTaxLaw.InheritanceTaxArt46WithdrawalMattersDelegationSpec

/-! Kernel-checked checks for DELEGATION 「前各項に定めるもののほか、物納の撤回に関する手続に関し必要な事項は、政令で定める。」. -/
namespace JapanTaxLaw.InheritanceTaxArt46WithdrawalMattersDelegation

example : inScope true = true := designated_in_scope
example : inScope false = false := undesignated_out_of_scope
example : inScope true = true ↔ SpecInScope true := spec_agreement true
example : inScope false = true ↔ SpecInScope false := spec_agreement false

end JapanTaxLaw.InheritanceTaxArt46WithdrawalMattersDelegation
