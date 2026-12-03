import JapanTaxLaw.HighPolyethyleneTerephthalateAntidumpingSeparateTariff

/-
Independent restatement of article 4(1), law 429CO0000000234, revision
429CO0000000234_20230204_505CO0000000028. The spec definitions do not call the
implementation; only bridge theorems refer to it. Source correspondence is checked
separately by `scripts/ci/transcription_audit.py`, not inferred from Lean proofs.
-/

namespace JapanTaxLaw.HighPolyethyleneTerephthalateAntidumpingSeparateTariff

/-- Independent name for separate application to each duty stream. -/
def specApplyChapterTwoSeparately (_ : DutyStream) : Bool := true

/-- Independently restated number of streams: two, not one merged duty. -/
def specSeparateDutyCount : Nat := 2

/-- Independent rate-basis choice. -/
def specSelectRateBasis (treatySpecialRateApplies : Bool) : RateBasis :=
  if treatySpecialRateApplies then .treatySpecialRate else .appendedTable

theorem agreeApplyChapterTwoSeparately (d : DutyStream) :
    applyChapterTwoSeparately d = specApplyChapterTwoSeparately d := by
  unfold applyChapterTwoSeparately specApplyChapterTwoSeparately
  rfl

theorem agreeSeparateDutyCount : separateDutyCount = specSeparateDutyCount := by
  unfold separateDutyCount specSeparateDutyCount
  rfl

theorem agreeSelectRateBasis (treatySpecialRateApplies : Bool) :
    selectRateBasis treatySpecialRateApplies = specSelectRateBasis treatySpecialRateApplies := by
  unfold selectRateBasis specSelectRateBasis
  rfl

end JapanTaxLaw.HighPolyethyleneTerephthalateAntidumpingSeparateTariff
