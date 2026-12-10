import JapanTaxLaw.TaxFinance

/-
# TreatyEntityMemberApplication

Normative units: `NORM|0c5bbb344cb4d605c413e96fc5521b0532958d99ae7cc3a70be1e4c45844fb23`
and `NORM|387cfafd45ebb614f7a3ff5476524df5b787bf0fb8b42c6c076754db589b7063`.
租税条約認定省令 `416M60000040025`, revision
`416M60000040025_20250401_507M60000040034`, Article 2(4), sentences 1–2.
Raw SHA-256: `ce66d8c6a16c9f26444f98cb3b69bc1057ceadbe353554dbaed311a8970077ae`.

Pinned source, flattened from the e-Gov Ruby nodes:
「相手国団体所得、第三国団体所得又は特定所得（以下この項において「相手国団体所得等」という。）の支払を受ける第二項第三号ハに規定する相手国団体、同項第四号ハに規定する第三国団体又は同項第五号ハに規定する相手国団体（以下この項において「相手国団体等」という。）の構成員（以下この項において「相手国団体等構成員」という。）がその支払を受ける当該相手国団体所得等に係る相手国団体等の他の全ての構成員から、当該他の全ての構成員が支払を受ける当該相手国団体等に係る相手国団体所得等につき当該他の全ての構成員が提出する第一項に規定する申請書（以下この項において「構成員認定申請書」という。）に記載すべき第二項第三号から第五号までに規定する事項の通知を受けた場合には、当該相手国団体等構成員は、その支払を受ける当該相手国団体所得等につき当該相手国団体等構成員に係る同項第三号から第五号までに掲げる事項のほか、当該通知を受けた事項を併せて記載した構成員認定申請書を第一項の規定に基づき提出することができる。」
「この場合において、当該他の全ての構成員については、その者が支払を受ける当該相手国団体等に係る相手国団体所得等につき構成員認定申請書の提出があったものとみなす。」

Scope: the other-member notice conditions are caller-established Boolean facts;
this model captures only the permission to use a combined filing and the
resulting deeming effect when that combined filing is actually made. It does
not decide treaty eligibility, income classification, information accuracy,
or the requirements of Article 2(1)–(3). No legal correctness claim.
-/

namespace JapanTaxLaw.TreatyEntityMemberApplication

/-- Facts required by the Article 2(4) combined member-application route. -/
structure NoticeFacts where
  eligibleEntityIncome : Bool
  noticesFromEveryOtherMember : Bool
  noticesCoverRequiredMatters : Bool
  deriving DecidableEq, Repr

/-- The member may use the combined application route only when every
    statutory notice condition is established. -/
def maySubmitCombinedApplication (facts : NoticeFacts) : Bool :=
  facts.eligibleEntityIncome && facts.noticesFromEveryOtherMember &&
    facts.noticesCoverRequiredMatters

/-- Once the combined application is actually submitted under the permitted
    route, the notices' other members are deemed to have filed their own forms. -/
def otherMembersDeemedFiled (facts : NoticeFacts) (combinedApplicationSubmitted : Bool) : Bool :=
  maySubmitCombinedApplication facts && combinedApplicationSubmitted

/-- The combined application includes the member's own matters and the matters
    notified by the other members. -/
def combinedApplicationContents (ownMatters notifiedMatters : List String) : List String :=
  ownMatters ++ notifiedMatters

end JapanTaxLaw.TreatyEntityMemberApplication
