import JapanTaxLaw.TaxFinance

/-
# TreatyMemberNoticeApplication — treaty-recognition ordinance art.2(4)

Pinned exact unit: NORM|0c5bbb344cb4d605c413e96fc5521b0532958d99ae7cc3a70be1e4c45844fb23
Law 416M60000040025, revision 416M60000040025_20250401_507M60000040034,
Article 2 paragraph 4. Exact source is pinned in
data/TRANSCRIPTION_PINS/TreatyMemberNoticeApplication.json.

Scope: the member may submit an application including its own matters and
matters notified by every other member, when the caller establishes that the
member is in the clause's covered payment/member class and has received all
required notices. Entity classification, payment characterization, notice
completeness, and the detailed contents of each matter are caller-established.
This does not impose a filing duty or determine treaty eligibility.
-/

namespace JapanTaxLaw.TreatyMemberNoticeApplication

abbrev MatterId := Nat

structure FilingFacts where
  coveredMember : Bool
  notifiedByEveryOtherMember : Bool
  ownMatters : List MatterId
  mattersNotifiedByOthers : List MatterId
  deriving Repr, DecidableEq

/-- 条文の主体・所得要件と全構成員からの通知を入力済み事実として受け取る。 -/
def maySubmitCombinedApplication (facts : FilingFacts) : Bool :=
  facts.coveredMember && facts.notifiedByEveryOtherMember

/-- 申請可能な場合も、本人事項と通知事項を別フィールドに保持する。 -/
def combinedApplicationDisclosure (facts : FilingFacts) : Option (List MatterId × List MatterId) :=
  if maySubmitCombinedApplication facts then
    some (facts.ownMatters, facts.mattersNotifiedByOthers)
  else
    none

theorem maySubmitWhenBothFacts (facts : FilingFacts) :
    facts.coveredMember = true → facts.notifiedByEveryOtherMember = true →
      maySubmitCombinedApplication facts = true := by
  intro hMember hNotices
  simp [maySubmitCombinedApplication, hMember, hNotices]

theorem cannotSubmitWithoutCompleteNotices (facts : FilingFacts) :
    facts.notifiedByEveryOtherMember = false →
      maySubmitCombinedApplication facts = false := by
  intro h
  simp [maySubmitCombinedApplication, h]

end JapanTaxLaw.TreatyMemberNoticeApplication
