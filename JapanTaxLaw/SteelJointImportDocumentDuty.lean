import Std
import JapanTaxLaw.TaxFinance

/-
# SteelJointImportDocumentDuty — 炭素鋼製突合せ溶接式継手不当廉売関税政令 第三条第三項

Pinned source:
  Law id: 429CO0000000324
  Revision: 429CO0000000324_20180331_430CO0000000121
  Raw snapshot: data/raw/429CO0000000324_20180331_430CO0000000121.law.json
  SHA-256: 6c7bc7c349795ae73875b2f6b5cdf1eff0f9aba8aaa9aa650d8b2a63c7dcd3db
  Article 3, Paragraph 3, Sentence 1
  Source path: LawBody[2]/MainProvision/MainProvision[2]/Article:3/Article#3/
               Paragraph#3/ParagraphSentence/Sentence#1
  Normative unit: NORM|11e022c2618e1d4b13096ce2868694db3056fd99b0dfdfda59ba45f9a561d9d0

原文逐語:
  「大韓民国を原産地とする炭素鋼製突合せ溶接式継手又は保税工場若しくは総合保税地域において行われた大韓民国を原産地とする炭素鋼製突合せ溶接式継手を原料の一部とする製造による製品である外国貨物を輸入しようとする者は、当該炭素鋼製突合せ溶接式継手の生産者の作成した当該炭素鋼製突合せ溶接式継手の生産を証する書類その他税率の適用のために必要な書類を税関長に提出しなければならない。」

The statutory goods-description test and which additional records are needed for
the tariff are caller-established facts. This model checks the filing duty:
an importer intending to import covered goods must submit the producer's
production evidence and any other tariff-application documents required for
that case to the customs chief.

Not modelled: interpretation of covered goods, proof authenticity, tariff
classification/rate, customs procedure, other paragraphs/laws, or legal review.
LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.SteelJointImportDocumentDuty

/-- 外国貨物・対象品記述への該当性は別途確認済みの入力事実。 -/
structure FilingFacts where
  intendsToImport : Bool
  goodsMeetArticle3Paragraph3Description : Bool
  producerProductionEvidenceSubmittedToCustomsChief : Bool
  otherTariffDocumentsRequired : Bool
  otherTariffDocumentsSubmittedToCustomsChief : Bool
  deriving DecidableEq, Repr

/-- 輸入しようとする者に第3項の書類提出義務が発生するか。 -/
def dutyApplies (f : FilingFacts) : Bool :=
  f.intendsToImport && f.goodsMeetArticle3Paragraph3Description

/-- 生産証明と当該案件で必要な追加書類が税関長へ提出されているか。 -/
def filingCompliant (f : FilingFacts) : Bool :=
  if dutyApplies f then
    f.producerProductionEvidenceSubmittedToCustomsChief &&
      (!f.otherTariffDocumentsRequired || f.otherTariffDocumentsSubmittedToCustomsChief)
  else
    true

theorem duty_applies_iff_intended (f : FilingFacts) :
    dutyApplies f = true ↔
      f.intendsToImport = true ∧ f.goodsMeetArticle3Paragraph3Description = true := by
  simp [dutyApplies]

theorem producer_evidence_required (f : FilingFacts)
    (hi : f.intendsToImport = true)
    (hg : f.goodsMeetArticle3Paragraph3Description = true)
    (hc : filingCompliant f = true) :
    f.producerProductionEvidenceSubmittedToCustomsChief = true := by
  simp [filingCompliant, dutyApplies, hi, hg] at hc
  exact hc.1

theorem other_documents_required_when_needed (f : FilingFacts)
    (hi : f.intendsToImport = true)
    (hg : f.goodsMeetArticle3Paragraph3Description = true)
    (hn : f.otherTariffDocumentsRequired = true)
    (hc : filingCompliant f = true) :
    f.otherTariffDocumentsSubmittedToCustomsChief = true := by
  simp [filingCompliant, dutyApplies, hi, hg, hn] at hc
  exact hc.2

end JapanTaxLaw.SteelJointImportDocumentDuty
