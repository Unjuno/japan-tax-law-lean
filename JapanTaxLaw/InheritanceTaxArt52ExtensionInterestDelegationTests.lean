import JapanTaxLaw.InheritanceTaxArt52ExtensionInterestDelegationSpec

/-! Kernel-checked checks for DELEGATION 「前各項に定めるもののほか、延納の許可、却下、取下げ又は取消しに係る利子税の額の計算について必要な事項は、政令で定める。」. -/
namespace JapanTaxLaw.InheritanceTaxArt52ExtensionInterestDelegation

example : inScope true = true := designated_in_scope
example : inScope false = false := undesignated_out_of_scope
example : inScope true = true ↔ SpecInScope true := spec_agreement true
example : inScope false = true ↔ SpecInScope false := spec_agreement false

end JapanTaxLaw.InheritanceTaxArt52ExtensionInterestDelegation
