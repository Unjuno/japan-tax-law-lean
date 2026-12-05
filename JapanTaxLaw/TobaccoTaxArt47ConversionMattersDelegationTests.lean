import JapanTaxLaw.TobaccoTaxArt47ConversionMattersDelegationSpec

/-! Kernel-checked checks for DELEGATION 「前各項に定めるもののほか、これらの規定に規定する製造たばこの本数の換算方法について必要な事項は、政令で定める。」. -/
namespace JapanTaxLaw.TobaccoTaxArt47ConversionMattersDelegation

example : inScope true = true := designated_in_scope
example : inScope false = false := undesignated_out_of_scope
example : inScope true = true ↔ SpecInScope true := spec_agreement true
example : inScope false = true ↔ SpecInScope false := spec_agreement false

end JapanTaxLaw.TobaccoTaxArt47ConversionMattersDelegation
