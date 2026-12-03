import JapanTaxLaw.LocalTaxArt72_80_2CorporateTrustApplicationDelegationSpec

/-! Kernel-checked checks for DELEGATION 「前各項に定めるもののほか、法人課税信託等の受託者についてのこの節の規定の適用に関し必要な事項は、政令で定める。」. -/
namespace JapanTaxLaw.LocalTaxArt72_80_2CorporateTrustApplicationDelegation

example : inScope true = true := designated_in_scope
example : inScope false = false := undesignated_out_of_scope
example : inScope true = true ↔ SpecInScope true := spec_agreement true
example : inScope false = true ↔ SpecInScope false := spec_agreement false

end JapanTaxLaw.LocalTaxArt72_80_2CorporateTrustApplicationDelegation
