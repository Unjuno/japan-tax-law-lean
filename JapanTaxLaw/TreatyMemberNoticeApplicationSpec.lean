import JapanTaxLaw.TreatyMemberNoticeApplication

/-! Independent Prop-form specification for the notification-based filing permission. -/

namespace JapanTaxLaw.TreatyMemberNoticeApplication

def specPermission (facts : FilingFacts) : Prop :=
  facts.coveredMember = true ∧ facts.notifiedByEveryOtherMember = true

def specDisclosure (facts : FilingFacts) : Option (List MatterId × List MatterId) :=
  if facts.coveredMember then
    if facts.notifiedByEveryOtherMember then
      some (facts.ownMatters, facts.mattersNotifiedByOthers)
    else
      none
  else
    none

theorem agreePermission (facts : FilingFacts) :
    specPermission facts ↔ maySubmitCombinedApplication facts = true := by
  cases hMember : facts.coveredMember <;>
    cases hNotices : facts.notifiedByEveryOtherMember <;>
    simp [specPermission, maySubmitCombinedApplication, hMember, hNotices]

theorem agreeDisclosure (facts : FilingFacts) :
    specDisclosure facts = combinedApplicationDisclosure facts := by
  cases hMember : facts.coveredMember <;>
    cases hNotices : facts.notifiedByEveryOtherMember <;>
    simp [specDisclosure, combinedApplicationDisclosure, maySubmitCombinedApplication,
      hMember, hNotices]

end JapanTaxLaw.TreatyMemberNoticeApplication
