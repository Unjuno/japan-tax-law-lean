import JapanTaxLaw.ConsumptionTaxReformFairTransferSpec

namespace JapanTaxLaw.ConsumptionTaxReformFairTransfer

example : recordedFrameworkComplete allRecorded = true := by decide
example : recordedFrameworkComplete { allRecorded with considersPhasedIncrease := false } = false := by decide
example : recordedFrameworkComplete { allRecorded with recordsAimToAvoidPassThroughHindrance := false } = false := by decide
example : recordedFrameworkComplete { allRecorded with recordsBusinessRealityAssessment := false } = false := by decide
example : recordedFrameworkComplete { allRecorded with recordsStrongerMeasures := false } = false := by decide
example : recordedFrameworkComplete { allRecorded with recordsGuidanceDisseminationAndConsultation := false } = false := by decide
example : recordedFrameworkComplete { allRecorded with recordsSmallBusinessConsultationAndTraining := false } = false := by decide
example : recordedFrameworkComplete { allRecorded with recordsUnfairTradeEnforcementAndMonitoring := false } = false := by decide
example : recordedFrameworkComplete { allRecorded with recordsPriceIncreaseInvestigationAndOversight := false } = false := by decide
example : recordedFrameworkComplete { allRecorded with recordsCabinetCoordinationHeadquarters := false } = false := by decide
example : recordedFrameworkComplete { allRecorded with recordsNecessaryCompetitionAndSubcontractLawMeasures := false } = false := by decide
example (f : ConditionFacts) : recordedFrameworkComplete f = true ↔ specRecordedFrameworkComplete f :=
  agreeRecordedFrameworkComplete f

end JapanTaxLaw.ConsumptionTaxReformFairTransfer
