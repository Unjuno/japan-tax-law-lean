import JapanTaxLaw.HotDipGalvanizedSteelScopeException
import JapanTaxLaw.HotDipGalvanizedSteelScopeExceptionSpec

namespace JapanTaxLaw.HotDipGalvanizedSteelScopeException

theorem agreesWithSpec (headingA headingB hotDip otherAlloy : Bool)
    (boron manganese titanium total bNum bDen mNum mDen tNum tDen : Nat)
    (otherBelow listedException : Bool) :
    branchApplies headingA headingB hotDip otherAlloy boron manganese titanium total
      bNum bDen mNum mDen tNum tDen otherBelow listedException =
    specBranch headingA headingB hotDip otherAlloy boron manganese titanium total
      bNum bDen mNum mDen tNum tDen otherBelow listedException := by
  simp [branchApplies, specBranch, atLeastThreshold, specAtLeast, Nat.mul_comm]

-- The threshold is inclusive for each of the three alternative elements.
example : atLeastThreshold 10 100 1 10 = true := by decide
example : atLeastThreshold 9 100 1 10 = false := by decide
example : atLeastThreshold 1 10 1 10 = true := by decide

-- Each qualifying element can independently satisfy the OR branch.
example : branchApplies true false true true 10 0 0 100 1 10 1 10 1 10 true false = true := by decide
example : branchApplies false true true true 0 10 0 100 1 10 1 10 1 10 true false = true := by decide
example : branchApplies true false true true 0 0 10 100 1 10 1 10 1 10 true false = true := by decide

-- Each independent required gate and the exception exclusion is enforced.
example : branchApplies false false true true 10 0 0 100 1 10 1 10 1 10 true false = false := by decide
example : branchApplies true false false true 10 0 0 100 1 10 1 10 1 10 true false = false := by decide
example : branchApplies true false true false 10 0 0 100 1 10 1 10 1 10 true false = false := by decide
example : branchApplies true false true true 10 0 0 100 1 10 1 10 1 10 false false = false := by decide
example : branchApplies true false true true 10 0 0 100 1 10 1 10 1 10 true true = false := by decide

example : branchApplies true false true true 10 0 0 100 1 10 1 10 1 10 true false =
    specBranch true false true true 10 0 0 100 1 10 1 10 1 10 true false :=
  agreesWithSpec true false true true 10 0 0 100 1 10 1 10 1 10 true false

end JapanTaxLaw.HotDipGalvanizedSteelScopeException
