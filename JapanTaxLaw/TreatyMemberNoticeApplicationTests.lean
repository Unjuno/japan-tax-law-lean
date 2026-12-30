import JapanTaxLaw.TreatyMemberNoticeApplicationSpec

namespace JapanTaxLaw.TreatyMemberNoticeApplication

example : maySubmitCombinedApplication ⟨true, true, [1, 2], [3, 4]⟩ = true := by decide
example : maySubmitCombinedApplication ⟨true, false, [1], [2]⟩ = false := by decide
example : maySubmitCombinedApplication ⟨false, true, [1], [2]⟩ = false := by decide
example : combinedApplicationDisclosure ⟨true, true, [1, 2], [3, 4]⟩ = some ([1, 2], [3, 4]) := by decide
example : combinedApplicationDisclosure ⟨true, false, [1], [2]⟩ = none := by decide
example (facts : FilingFacts) : specDisclosure facts = combinedApplicationDisclosure facts := agreeDisclosure facts
example (facts : FilingFacts) : specPermission facts ↔ maySubmitCombinedApplication facts = true := agreePermission facts

end JapanTaxLaw.TreatyMemberNoticeApplication
