import JapanTaxLaw.TreatyMemberJointCertification
import JapanTaxLaw.TreatyMemberJointCertificationSpec

/-
Kernel-decided boundary cases for Article 2(4), first sentence only.
These do not establish treaty entitlement, entity membership, or the contents
of the information items in Article 2(3)-(5).
-/

namespace JapanTaxLaw.TreatyMemberJointCertification

def completeJointApplication : JointApplicationFacts := ⟨true, true, true, true⟩
def missingOtherMemberNotice : JointApplicationFacts := ⟨true, false, true, true⟩
def notCoveredIncomeMember : JointApplicationFacts := ⟨false, true, true, true⟩
def missingOwnMatters : JointApplicationFacts := ⟨true, true, false, true⟩
def missingNotifiedMatters : JointApplicationFacts := ⟨true, true, true, false⟩

example : maySubmitJointApplication completeJointApplication = true := by decide
example : jointApplicationContainsRequiredMatters completeJointApplication = true := by decide
example : maySubmitJointApplication missingOtherMemberNotice = false := by decide
example : maySubmitJointApplication notCoveredIncomeMember = false := by decide
example : jointApplicationContainsRequiredMatters missingOwnMatters = false := by decide
example : jointApplicationContainsRequiredMatters missingNotifiedMatters = false := by decide
example : maySubmitJointApplication completeJointApplication = true ↔
    specMaySubmitJointApplication completeJointApplication := by
  exact agree_maySubmitJointApplication completeJointApplication
example : jointApplicationContainsRequiredMatters missingNotifiedMatters = true ↔
    specJointApplicationContainsRequiredMatters missingNotifiedMatters := by
  exact agree_jointApplicationContainsRequiredMatters missingNotifiedMatters

end JapanTaxLaw.TreatyMemberJointCertification
