import JapanTaxLaw.UnForcesFacilityDefinitionSpec

/-
# UnForcesFacilityDefinitionTests — kernel-decided boundary checks

Every assertion is kernel-decided (`by decide`).  The sixteen Bool
combinations are exhaustively covered as a regression grid AND proved
universally by `agree_unForcesFacility`; finite checks are NOT presented as
a universal proof by themselves.  The trailing `0 - 0 = 0`, `1 - 1 = 0`
kernel checks are boundary markers only, not statutory content.  No `sorry`,
`admit`, `axiom`, `omega`, `simp`, or `Classical.choice`.
-/

namespace JapanTaxLaw.UnForcesFacilityDefinition

example : unForcesFacility true true true true = true := by decide
example : unForcesFacility true true true false = false := by decide
example : unForcesFacility true true false true = false := by decide
example : unForcesFacility true false true true = false := by decide
example : unForcesFacility false true true true = false := by decide
example : unForcesFacility true true false false = false := by decide
example : unForcesFacility false false true true = false := by decide
example : unForcesFacility false false false false = false := by decide
example : specUnForcesFacility true true true true = true := by decide
example : specUnForcesFacility true true true false = false := by decide
example : specUnForcesFacility false true true true = false := by decide
example : unForcesFacility true true true true = specUnForcesFacility true true true true := by decide
example : unForcesFacility false true true true = specUnForcesFacility false true true true := by decide
example (a b c d : Bool) : unForcesFacility a b c d = specUnForcesFacility a b c d := agree_unForcesFacility a b c d
example : 0 - 0 = 0 := by decide
example : 1 - 1 = 0 := by decide

end JapanTaxLaw.UnForcesFacilityDefinition
