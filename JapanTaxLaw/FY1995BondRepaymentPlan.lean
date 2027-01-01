import JapanTaxLaw.TaxFinance

/-!
# FY1995BondRepaymentPlan — Diet submission condition

Pinned source:
  Law id: 408AC0000000002
  Revision: 408AC0000000002_19960223_000000000000000
  Raw SHA-256: 3ff89a7a62e99caa577bf83a447ae1836cdbbcfc778caf6686316921fef52a5f
  Normative unit: NORM|84c3f772f5456d45c183a655f8f67d00127548877f0f12959491910048d85efa
  Source path: LawBody[1]/MainProvision/MainProvision[2]/Article:3/Article#3/Paragraph#1/ParagraphSentence/Sentence
  Exact text: 「政府は、第一条の議決を経ようとするときは、同条の公債の償還の計画を国会に提出しなければならない。」

Scope: model only the conditional submission duty. “First Article resolution” is an
input fact; plan content, timing beyond that condition, and legal correctness are
not modelled. Human legal review remains pending.
-/

namespace JapanTaxLaw.FY1995BondRepaymentPlan

/-- Under Article 3, the submission duty is triggered when seeking the Article 1 resolution. -/
def mustSubmitRepaymentPlan (seekingArticleOneResolution : Bool) : Bool :=
  seekingArticleOneResolution

theorem submission_required_when_seeking_resolution :
    mustSubmitRepaymentPlan true = true := rfl

theorem no_trigger_outside_condition :
    mustSubmitRepaymentPlan false = false := rfl

end JapanTaxLaw.FY1995BondRepaymentPlan
