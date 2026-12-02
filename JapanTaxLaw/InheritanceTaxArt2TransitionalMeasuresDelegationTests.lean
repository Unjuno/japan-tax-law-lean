import JapanTaxLaw.InheritanceTaxArt2TransitionalMeasuresDelegationSpec

/-! Kernel-checked checks for DELEGATION 「前各項に定めるもののほか、この法律の施行に関し必要な経過措置は、政令で定める。」. -/
namespace JapanTaxLaw.InheritanceTaxArt2TransitionalMeasuresDelegation

example : inScope true = true := designated_in_scope
example : inScope false = false := undesignated_out_of_scope
example : inScope true = true ↔ SpecInScope true := spec_agreement true
example : inScope false = true ↔ SpecInScope false := spec_agreement false

end JapanTaxLaw.InheritanceTaxArt2TransitionalMeasuresDelegation
