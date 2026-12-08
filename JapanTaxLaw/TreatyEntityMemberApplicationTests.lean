import JapanTaxLaw.TreatyEntityMemberApplicationSpec

/-! Boundary cases for Article 2(4): permission is conditional, and the legal
    deeming effect follows actual combined filing. -/
namespace JapanTaxLaw.TreatyEntityMemberApplication

def allNoticeFacts : NoticeFacts := ⟨true, true, true⟩

example : maySubmitCombinedApplication ⟨false, true, true⟩ = false := by decide
example : maySubmitCombinedApplication ⟨true, false, true⟩ = false := by decide
example : maySubmitCombinedApplication ⟨true, true, false⟩ = false := by decide
example : maySubmitCombinedApplication allNoticeFacts = true := by decide

example : otherMembersDeemedFiled allNoticeFacts false = false := by decide
example : otherMembersDeemedFiled ⟨false, true, true⟩ true = false := by decide
example : otherMembersDeemedFiled allNoticeFacts true = true := by decide

example : combinedApplicationContents ["member facts"] ["notified facts"] =
    ["member facts", "notified facts"] := by decide

example (facts : NoticeFacts) :
    specMaySubmitCombinedApplication facts = maySubmitCombinedApplication facts :=
      agreeMaySubmitCombinedApplication facts
example (facts : NoticeFacts) (submitted : Bool) :
    specOtherMembersDeemedFiled facts submitted = otherMembersDeemedFiled facts submitted :=
      agreeOtherMembersDeemedFiled facts submitted

end JapanTaxLaw.TreatyEntityMemberApplication
