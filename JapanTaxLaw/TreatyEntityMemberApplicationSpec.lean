import JapanTaxLaw.TreatyEntityMemberApplication

/-! Independent truth-table specification for the Treaty Entity Article 2(4)
combined application and deeming effect. -/
namespace JapanTaxLaw.TreatyEntityMemberApplication

def specMaySubmitCombinedApplication (facts : NoticeFacts) : Bool :=
  if facts.eligibleEntityIncome then
    if facts.noticesFromEveryOtherMember then facts.noticesCoverRequiredMatters else false
  else false

def specOtherMembersDeemedFiled (facts : NoticeFacts) (submitted : Bool) : Bool :=
  if specMaySubmitCombinedApplication facts then submitted else false

def specCombinedApplicationContents (ownMatters notifiedMatters : List String) : List String :=
  ownMatters ++ notifiedMatters

theorem agreeMaySubmitCombinedApplication (facts : NoticeFacts) :
    specMaySubmitCombinedApplication facts = maySubmitCombinedApplication facts := by
  cases facts with
  | mk eligible allNotices complete => cases eligible <;> cases allNotices <;> cases complete <;> rfl

theorem agreeOtherMembersDeemedFiled (facts : NoticeFacts) (submitted : Bool) :
    specOtherMembersDeemedFiled facts submitted = otherMembersDeemedFiled facts submitted := by
  cases facts with
  | mk eligible allNotices complete =>
    cases eligible <;> cases allNotices <;> cases complete <;> cases submitted <;> rfl

theorem agreeCombinedApplicationContents (ownMatters notifiedMatters : List String) :
    specCombinedApplicationContents ownMatters notifiedMatters =
      combinedApplicationContents ownMatters notifiedMatters := by
  rfl

end JapanTaxLaw.TreatyEntityMemberApplication
