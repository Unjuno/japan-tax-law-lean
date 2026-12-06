import Std
import JapanTaxLaw.TaxFinance

/-
# TreatyMemberJointCertification — 租税条約認定省令 第二条第四項第一文

Pinned source:
  Law id: 416M60000040025
  Revision: 416M60000040025_20250401_507M60000040034 (current enforced)
  Raw snapshot: data/raw/416M60000040025_20250401_507M60000040034.law.json
  SHA-256: ce66d8c6a16c9f26444f98cb3b69bc1057ceadbe353554dbaed311a8970077ae
  Article 2, Paragraph 4, Sentence 1
  Source path: LawBody[2]/MainProvision/MainProvision[1]/Article:2/Article#2/Paragraph#4/ParagraphSentence/Sentence#1
  Normative unit: NORM|0c5bbb344cb4d605c413e96fc5521b0532958d99ae7cc3a70be1e4c45844fb23

Verbatim source sentence:
相手国団体所得、第三国団体所得又は特定所得（以下この項において「相手国団体所得等」という。）の支払を受ける第二項第三号ハに規定する相手国団体、同項第四号ハに規定する第三国団体又は同項第五号ハに規定する相手国団体（以下この項において「相手国団体等」という。）の構成員（以下この項において「相手国団体等構成員」という。）がその支払を受ける当該相手国団体所得等に係る相手国団体等の他の全ての構成員から、当該他の全ての構成員が支払を受ける当該相手国団体等に係る相手国団体所得等につき当該他の全ての構成員が提出する第一項に規定する申請書（以下この項において「構成員認定申請書」という。）に記載すべき第二項第三号から第五号までに規定する事項の通知を受けた場合には、当該相手国団体等構成員は、その支払を受ける当該相手国団体所得等につき当該相手国団体等構成員に係る同項第三号から第五号までに掲げる事項のほか、当該通知を受けた事項を併せて記載した構成員認定申請書を第一項の規定に基づき提出することができる。

Scope: the qualified member's option to submit one certification application
using its own required matters and the matters notified by every other member.
Receipt of qualifying income / membership and completeness of notifications
are caller-established facts. This first sentence does not include the next
sentence's deeming effect for the other members.

No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.TreatyMemberJointCertification

/-- 対象所得を受ける相手国団体等の構成員であることは確認済みの入力事実。 -/
structure JointApplicationFacts where
  isMemberReceivingCoveredIncome : Bool
  receivedRequiredMattersFromEveryOtherMember : Bool
  ownRequiredMattersIncluded : Bool
  notifiedMattersIncluded : Bool
  deriving DecidableEq, Repr

/-- 全構成員から必要事項の通知を受けた構成員が共同申請手続を利用できる。 -/
def maySubmitJointApplication (f : JointApplicationFacts) : Bool :=
  f.isMemberReceivingCoveredIncome &&
    f.receivedRequiredMattersFromEveryOtherMember

/-- 共同申請の選択を用いる場合、自己の事項と通知された事項を併記する。 -/
def jointApplicationContainsRequiredMatters (f : JointApplicationFacts) : Bool :=
  maySubmitJointApplication f &&
    f.ownRequiredMattersIncluded && f.notifiedMattersIncluded

theorem may_submit_iff_qualified_and_notified (f : JointApplicationFacts) :
    maySubmitJointApplication f = true ↔
      f.isMemberReceivingCoveredIncome = true ∧
        f.receivedRequiredMattersFromEveryOtherMember = true := by
  cases f <;> simp [maySubmitJointApplication]

theorem joint_application_requires_both_sets_of_matters (f : JointApplicationFacts)
    (h : jointApplicationContainsRequiredMatters f = true) :
    f.ownRequiredMattersIncluded = true ∧ f.notifiedMattersIncluded = true := by
  simp [jointApplicationContainsRequiredMatters] at h
  exact ⟨h.1.2, h.2⟩

end JapanTaxLaw.TreatyMemberJointCertification
