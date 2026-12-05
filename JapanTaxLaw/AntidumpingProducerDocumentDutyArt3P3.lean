import Std

/-!
# AntidumpingProducerDocumentDutyArt3P3

Pinned source: 炭素鋼製突合せ溶接式継手に対して課する不当廉売関税に関する政令
  Law id: 429CO0000000324
  Revision: 429CO0000000324_20180331_430CO0000000121
  Raw source SHA-256: 6c7bc7c349795ae73875b2f6b5cdf1eff0f9aba8aaa9aa650d8b2a63c7dcd3db
  Normative unit: NORM|11e022c2618e1d4b13096ce2868694db3056fd99b0dfdfda59ba45f9a561d9d0
  Source path: LawBody[2]/MainProvision/MainProvision[2]/Article:3/Article#3/Paragraph#3/ParagraphSentence/Sentence#1

Pinned sentence (verbatim):
  「大韓民国を原産地とする炭素鋼製突合せ溶接式継手又は保税工場若しくは総合保税地域において行われた大韓民国を原産地とする炭素鋼製突合せ溶接式継手を原料の一部とする製造による製品である外国貨物を輸入しようとする者は、当該炭素鋼製突合せ溶接式継手の生産者の作成した当該炭素鋼製突合せ溶接式継手の生産を証する書類その他税率の適用のために必要な書類を税関長に提出しなければならない。」

This is a conditional documentation-duty slice. `triggerEstablished` means the
caller has independently established that the import is within the exact goods
and origin description of art. 3(3). The caller also supplies whether all other
documents necessary for rate application have been determined and submitted.
This module does not classify goods/origin, determine what additional documents
are necessary, or decide anti-dumping-rate eligibility.
-/

namespace JapanTaxLaw.AntidumpingProducerDocumentDutyArt3P3

/-- Facts needed for this narrow conditional compliance check. -/
structure FilingFacts where
  triggerEstablished : Bool
  producerCreatedProductionProofSubmitted : Bool
  allNecessaryRateDocumentsSubmitted : Bool
  deriving DecidableEq, Repr

/-- Under art. 3(3)'s trigger, both the named producer proof and the caller-
established necessary rate-application documents must be submitted. -/
def compliant (f : FilingFacts) : Bool :=
  !f.triggerEstablished ||
    (f.producerCreatedProductionProofSubmitted && f.allNecessaryRateDocumentsSubmitted)

theorem compliance_requires_both_when_triggered (f : FilingFacts)
    (h : f.triggerEstablished = true) (hc : compliant f = true) :
    f.producerCreatedProductionProofSubmitted = true ∧
      f.allNecessaryRateDocumentsSubmitted = true := by
  cases f with
  | mk trigger proof extra =>
    cases trigger with
    | false => cases h
    | true =>
      cases proof with
      | false =>
        change false = true at hc
        cases hc
      | true =>
        cases extra with
        | false =>
          change false = true at hc
          cases hc
        | true => exact ⟨rfl, rfl⟩

end JapanTaxLaw.AntidumpingProducerDocumentDutyArt3P3
