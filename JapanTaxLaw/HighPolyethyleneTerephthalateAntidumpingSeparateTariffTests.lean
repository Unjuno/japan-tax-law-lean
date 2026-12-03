import JapanTaxLaw.HighPolyethyleneTerephthalateAntidumpingSeparateTariff
import JapanTaxLaw.HighPolyethyleneTerephthalateAntidumpingSeparateTariffSpec

/-
Kernel-decided checks. Boundary cases include zero/small inputs, no treaty special
rate, and treaty special rate applies. These are not presented as legal advice or
as a universal claim beyond the separately proved theorems.
-/

namespace JapanTaxLaw.HighPolyethyleneTerephthalateAntidumpingSeparateTariff

example : applyChapterTwoSeparately DutyStream.antidumpingDuty = true := by decide
example : applyChapterTwoSeparately DutyStream.tariffRateDuty = true := by decide
example : dutyStreams.length = 0 ∨ dutyStreams.length = 1 ∨ dutyStreams.length = 2 := by decide
example : dutyStreams.length = 2 := by decide
example : separateDutyCount = 2 := by decide
example : DutyStream.antidumpingDuty ≠ DutyStream.tariffRateDuty := by decide

example : selectRateBasis false = RateBasis.appendedTable := by decide
example : selectRateBasis true = RateBasis.treatySpecialRate := by decide
example : selectRateBasis false = RateBasis.treatySpecialRate ∨ selectRateBasis false = RateBasis.appendedTable := by decide
example : selectRateBasis true = RateBasis.treatySpecialRate ∨ selectRateBasis true = RateBasis.appendedTable := by decide

example (d : DutyStream) : applyChapterTwoSeparately d = specApplyChapterTwoSeparately d := agreeApplyChapterTwoSeparately d
example : separateDutyCount = specSeparateDutyCount := agreeSeparateDutyCount
example : selectRateBasis false = specSelectRateBasis false := agreeSelectRateBasis false
example : selectRateBasis true = specSelectRateBasis true := agreeSelectRateBasis true
example (b : Bool) : selectRateBasis b = specSelectRateBasis b := agreeSelectRateBasis b

end JapanTaxLaw.HighPolyethyleneTerephthalateAntidumpingSeparateTariff
