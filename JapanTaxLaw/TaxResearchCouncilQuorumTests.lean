import JapanTaxLaw.TaxResearchCouncilQuorumSpec

/-
# TaxResearchCouncilQuorumTests — kernel-decided checks for 税制調査会組織規則 art.7 §1

All examples are closed Nat expressions discharged by `decide`, or applications
of kernel-checked universal theorems. Boundary categories: zero, small positive
inputs, and threshold below / at / above the statutory 三分の一 (= total/3).
-/
namespace JapanTaxLaw.TaxResearchCouncilQuorum

/-- 0/1 indicator used only to make boundary decisions explicit numeric results. -/
def quorumIndicator (present total : Nat) : Nat :=
  if quorumMet present total then 1 else 0

example : quorumIndicator 0 3 = 0 := by decide
example : quorumIndicator 1 3 = 1 := by decide
example : quorumIndicator 1 4 = 0 := by decide
example : quorumIndicator 2 3 = 1 := by decide
example : quorumIndicator 3 3 = 1 := by decide
example : quorumIndicator 0 0 = 0 := by decide

example : quorumMet 1 3 := by decide
example : quorumMet 2 6 := by decide
example : ¬ quorumMet 0 3 := by decide
example : ¬ quorumMet 1 4 := by decide
example : ¬ quorumMet 0 0 := by decide
example : quorumMet 5 5 := by decide
example : specQuorum 1 3 := by unfold specQuorum; decide
example : specQuorum 1 3 ↔ quorumMet 1 3 := agreeQuorum 1 3
example : quorumMet 1 3 → quorumMet 2 3 := quorumMonotone 1 2 3 (by decide)
example : ¬ quorumMet 0 7 := notQuorumWhenZeroPresent 7 (by decide)
example : quorumMet 7 7 := allPresentSuffices 7 (by decide)

end JapanTaxLaw.TaxResearchCouncilQuorum
