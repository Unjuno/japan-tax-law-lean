import JapanTaxLaw.NationalTaxAppealsBranchDirectory

/-
# NationalTaxAppealsBranchDirectory tests

Decidable smoke tests, pinned to law 345M50000040017 / revision
345M50000040017_20260710_508M60000040048.
Boundary inputs: branch ids 0, 1 and 12; no table entry is claimed.
-/

namespace JapanTaxLaw.NationalTaxAppealsBranchDirectory

example : infoFieldCount ⟨0⟩ = 0 := by decide
example : infoFieldCount ⟨1⟩ = 0 := by decide
example : infoFieldCount ⟨12⟩ = 0 := by decide
example : branchInfo ⟨0⟩ = none := by decide
example : fieldNames.length = 3 := by decide

end JapanTaxLaw.NationalTaxAppealsBranchDirectory
