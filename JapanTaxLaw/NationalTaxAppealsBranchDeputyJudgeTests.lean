import JapanTaxLaw.NationalTaxAppealsBranchDeputyJudge

/-
# NationalTaxAppealsBranchDeputyJudge tests

Decidable smoke tests, pinned to law 345CO0000000050 / revision
345CO0000000050_20010106_412CO0000000307.
Boundary inputs: designated = true (count 1) and designated = false (count 0);
aggregate counts exercised at 0, 1 and 12 designated/non-designated entries.
-/

namespace JapanTaxLaw.NationalTaxAppealsBranchDeputyJudge

example : deputyChiefCount ⟨true⟩ = 1 := by decide
example : deputyChiefCount ⟨false⟩ = 0 := by decide
example : (⟨true⟩ : Branch).designated = true := by decide
example : (⟨false⟩ : Branch).designated = false := by decide
example : deputyChiefFilledBy = Official.nationalTaxJudge := by decide
example : deputyChiefCounts [] = 0 := by decide
example : deputyChiefCounts [⟨true⟩] = 1 := by decide
example : deputyChiefCounts [⟨false⟩] = 0 := by decide
example : deputyChiefCounts (List.replicate 0 ⟨true⟩) = 0 := by decide
example : deputyChiefCounts (List.replicate 1 ⟨true⟩) = 1 := by decide
example : deputyChiefCounts (List.replicate 12 ⟨false⟩) = 0 := by decide

end JapanTaxLaw.NationalTaxAppealsBranchDeputyJudge
