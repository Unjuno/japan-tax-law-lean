import JapanTaxLaw.TreatyMemberJointCertification

/-!
# Explicit scope declaration

Law id: 416M60000040025
Revision: 416M60000040025_20250401_507M60000040034
Article 2, Paragraph 4, Sentence 1
Normative unit ID: NORM|0c5bbb344cb4d605c413e96fc5521b0532958d99ae7cc3a70be1e4c45844fb23
Source path: LawBody[2]/MainProvision/MainProvision[1]/Article:2/Article#2/Paragraph#4/ParagraphSentence/Sentence#1
-/

/-
# Independent proposition specification — joint certification application

Verbatim source sentence:
相手国団体所得、第三国団体所得又は特定所得（以下この項において「相手国団体所得等」という。）の支払を受ける第二項第三号ハに規定する相手国団体、同項第四号ハに規定する第三国団体又は同項第五号ハに規定する相手国団体（以下この項において「相手国団体等」という。）の構成員（以下この項において「相手国団体等構成員」という。）がその支払を受ける当該相手国団体所得等に係る相手国団体等の他の全ての構成員から、当該他の全ての構成員が支払を受ける当該相手国団体等に係る相手国団体所得等につき当該他の全ての構成員が提出する第一項に規定する申請書（以下この項において「構成員認定申請書」という。）に記載すべき第二項第三号から第五号までに規定する事項の通知を受けた場合には、当該相手国団体等構成員は、その支払を受ける当該相手国団体所得等につき当該相手国団体等構成員に係る同項第三号から第五号までに掲げる事項のほか、当該通知を受けた事項を併せて記載した構成員認定申請書を第一項の規定に基づき提出することができる。

This specification states the permission condition and the contents of the
optional combined application as propositions. It deliberately excludes the
separate following sentence that deems the other members' applications filed.
Membership, covered income, notification completeness and the underlying
Article 2(3)-(5) information are inputs, not interpreted here. Human legal
review remains pending.
-/

namespace JapanTaxLaw.TreatyMemberJointCertification

/-- 独立仕様: 対象所得を受ける構成員が全他構成員の必要事項を受領している。 -/
def specMaySubmitJointApplication (f : JointApplicationFacts) : Prop :=
  f.isMemberReceivingCoveredIncome = true ∧
    f.receivedRequiredMattersFromEveryOtherMember = true

/-- 独立仕様: 任意の共同申請には自己及び通知された事項を含める。 -/
def specJointApplicationContainsRequiredMatters (f : JointApplicationFacts) : Prop :=
  specMaySubmitJointApplication f ∧
    f.ownRequiredMattersIncluded = true ∧ f.notifiedMattersIncluded = true

theorem agree_maySubmitJointApplication (f : JointApplicationFacts) :
    maySubmitJointApplication f = true ↔ specMaySubmitJointApplication f := by
  cases f <;> simp [maySubmitJointApplication, specMaySubmitJointApplication]

theorem agree_jointApplicationContainsRequiredMatters (f : JointApplicationFacts) :
    jointApplicationContainsRequiredMatters f = true ↔
      specJointApplicationContainsRequiredMatters f := by
  cases f <;>
    simp [jointApplicationContainsRequiredMatters, maySubmitJointApplication,
      specJointApplicationContainsRequiredMatters, specMaySubmitJointApplication,
      and_assoc]

end JapanTaxLaw.TreatyMemberJointCertification
