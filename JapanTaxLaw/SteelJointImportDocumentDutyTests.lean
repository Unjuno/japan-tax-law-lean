import JapanTaxLaw.SteelJointImportDocumentDuty
import JapanTaxLaw.SteelJointImportDocumentDutySpec

/-
Kernel-decided cases for the covered importer's document duty in Article 3(3).
These cases do not decide whether a particular shipment meets the statutory
goods description or which additional documents a tariff application needs.

Pinned law: 429CO0000000324, revision
429CO0000000324_20180331_430CO0000000121.
Normative unit: NORM|11e022c2618e1d4b13096ce2868694db3056fd99b0dfdfda59ba45f9a561d9d0.
-/

namespace JapanTaxLaw.SteelJointImportDocumentDuty

def completeCase : FilingFacts :=
  ⟨true, true, true, true, true⟩

def missingProducerEvidence : FilingFacts :=
  ⟨true, true, false, false, false⟩

def missingRequiredTariffDocuments : FilingFacts :=
  ⟨true, true, true, true, false⟩

def noFilingTrigger : FilingFacts :=
  ⟨false, true, false, false, false⟩

def goodsOutsideTrigger : FilingFacts :=
  ⟨true, false, false, false, false⟩

def noAdditionalDocumentsNeeded : FilingFacts :=
  ⟨true, true, true, false, false⟩

example : dutyApplies completeCase = true := by decide
example : filingCompliant completeCase = true := by decide
example : dutyApplies completeCase = true := by decide
example : filingCompliant missingProducerEvidence = false := by decide
example : filingCompliant missingRequiredTariffDocuments = false := by decide
example : filingCompliant noFilingTrigger = true := by decide
example : filingCompliant goodsOutsideTrigger = true := by decide
example : filingCompliant noAdditionalDocumentsNeeded = true := by decide
example : filingCompliant noFilingTrigger = true ↔
    specFilingCompliant noFilingTrigger := by
  exact agree_filingCompliant noFilingTrigger

end JapanTaxLaw.SteelJointImportDocumentDuty
