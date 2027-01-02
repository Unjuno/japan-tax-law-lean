import JapanTaxLaw.NationalTaxFundsLawSupplementaryArt24PreservedActs
import JapanTaxLaw.NationalTaxFundsLawSupplementaryArt24PreservedActsSpec

namespace JapanTaxLaw.NationalTaxFundsLawSupplementaryArt24PreservedActsTests
open JapanTaxLaw.NationalTaxFundsLawSupplementaryArt24PreservedActs
open JapanTaxLaw.NationalTaxFundsLawSupplementaryArt24PreservedActsSpec

example : oldLawContinuesFor ⟨true, true⟩ = true := by decide
example : oldLawContinuesFor ⟨true, false⟩ = false := by decide
example : oldLawContinuesFor ⟨false, true⟩ = false := by decide
example : oldLawContinuesFor ⟨false, false⟩ = false := by decide
example : sourceText = specSourceText := rfl

theorem implementation_spec_correspondence (officer beforeCommencement : Bool) :
    oldLawContinuesFor ⟨officer, beforeCommencement⟩ =
      specOldLawContinues officer beforeCommencement := by
  cases officer <;> cases beforeCommencement <;> rfl

example : specOldLawContinues true true = true := by decide
example : specOldLawContinues true false = false := by decide

end JapanTaxLaw.NationalTaxFundsLawSupplementaryArt24PreservedActsTests
