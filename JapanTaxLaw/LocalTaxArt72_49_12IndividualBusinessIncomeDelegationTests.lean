import JapanTaxLaw.LocalTaxArt72_49_12IndividualBusinessIncomeDelegationSpec

/-! Kernel-checked checks for DELEGATION 「前各項に定めるもののほか、個人の事業の所得の算定について必要な事項は、政令で定める。」. -/
namespace JapanTaxLaw.LocalTaxArt72_49_12IndividualBusinessIncomeDelegation

example : inScope true = true := designated_in_scope
example : inScope false = false := undesignated_out_of_scope
example : inScope true = true ↔ SpecInScope true := spec_agreement true
example : inScope false = true ↔ SpecInScope false := spec_agreement false

end JapanTaxLaw.LocalTaxArt72_49_12IndividualBusinessIncomeDelegation
