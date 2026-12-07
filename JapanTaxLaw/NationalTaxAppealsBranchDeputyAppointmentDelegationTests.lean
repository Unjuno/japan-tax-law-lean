import JapanTaxLaw.NationalTaxAppealsBranchDeputyAppointmentDelegationSpec

/-!
# NationalTaxAppealsBranchDeputyAppointmentDelegationTests — kernel-checked checks

Verifies DELEGATION 「国税不服審判所の支部（以下「支部」という。）のうち財務省令で定めるものに、次席国税審判官各一人を置き、国税審判官をもつてこれに充てる。」.
No `sorry`, `admit`, `Classical.choice`, `propext`, `Quot.sound`, `SKIP`.
-/

namespace JapanTaxLaw.NationalTaxAppealsBranchDeputyAppointmentDelegation

example : appointedForDesignatedBranch true 1 true = true := designated_one_national_tax_judge
example : appointedForDesignatedBranch false 1 true = false := no_ordinance_designation
example : appointedForDesignatedBranch true 0 true = false := zero_deputies
example : appointedForDesignatedBranch true 2 true = false := two_deputies
example : appointedForDesignatedBranch true 1 false = false := not_filled_with_national_tax_judge

example : appointedForDesignatedBranch true 1 true = true ↔ SpecCompliant true 1 true := spec_agreement true 1 true
example : appointedForDesignatedBranch false 1 true = true ↔ SpecCompliant false 1 true := spec_agreement false 1 true
example : appointedForDesignatedBranch true 0 true = true ↔ SpecCompliant true 0 true := spec_agreement true 0 true
example : appointedForDesignatedBranch true 2 true = true ↔ SpecCompliant true 2 true := spec_agreement true 2 true
example : appointedForDesignatedBranch true 1 false = true ↔ SpecCompliant true 1 false := spec_agreement true 1 false

end JapanTaxLaw.NationalTaxAppealsBranchDeputyAppointmentDelegation
