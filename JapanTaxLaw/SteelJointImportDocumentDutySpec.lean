import JapanTaxLaw.SteelJointImportDocumentDuty

/-!
# Explicit scope declaration

Law id: 429CO0000000324
Revision: 429CO0000000324_20180331_430CO0000000121
Article 3, Paragraph 3
Normative unit ID: NORM|11e022c2618e1d4b13096ce2868694db3056fd99b0dfdfda59ba45f9a561d9d0
Source path: LawBody[2]/MainProvision/MainProvision[2]/Article:3/Article#3/Paragraph#3/ParagraphSentence/Sentence#1
-/

/-
# SteelJointImportDocumentDutySpec — 第三条第三項の独立仕様

Normative unit NORM|11e022c2618e1d4b13096ce2868694db3056fd99b0dfdfda59ba45f9a561d9d0.
Law 429CO0000000324, revision 429CO0000000324_20180331_430CO0000000121.
The input facts treat the importer/covered-goods trigger and the need for
additional tariff records as caller-established. This specification states
the statutory consequence independently as propositions; it does not call
implementation functions.

The model covers only filing of the producer's production evidence and any
additional documents required to apply the tariff. Human legal review remains
pending.
-/

namespace JapanTaxLaw.SteelJointImportDocumentDuty

/-- 独立な命題表現で記述した、輸入意思に基づく提出義務の発生条件。 -/
def specDutyApplies (f : FilingFacts) : Prop :=
  f.intendsToImport = true ∧
    f.goodsMeetArticle3Paragraph3Description = true

/-- 義務がなければ充足扱い、義務があれば全ての必要書類を提出する。 -/
def specFilingCompliant (f : FilingFacts) : Prop :=
  ¬ specDutyApplies f ∨
    (f.producerProductionEvidenceSubmittedToCustomsChief = true ∧
      (f.otherTariffDocumentsRequired = false ∨
        f.otherTariffDocumentsSubmittedToCustomsChief = true))

theorem agree_dutyApplies (f : FilingFacts) :
    dutyApplies f = true ↔ specDutyApplies f := by
  cases f with
  | mk intends goodsCovered producer otherNeeded otherSubmitted =>
    cases intends <;> cases goodsCovered <;>
      simp [dutyApplies, specDutyApplies]

theorem agree_filingCompliant (f : FilingFacts) :
    filingCompliant f = true ↔ specFilingCompliant f := by
  cases f with
  | mk intends goodsCovered producer otherNeeded otherSubmitted =>
    cases intends <;>
      cases goodsCovered <;>
      cases producer <;> cases otherNeeded <;> cases otherSubmitted <;>
        simp [filingCompliant, dutyApplies, specFilingCompliant, specDutyApplies]

end JapanTaxLaw.SteelJointImportDocumentDuty
