import JapanTaxLaw.FracVald3ac0b3771Spec

namespace JapanTaxLaw.FracVald3ac0b3771

example : applyFraction 0 = 0 := zero_base
example : applyFraction 78 = 22 := by decide
example : specApply 78 = applyFraction 78 := agree 78

end JapanTaxLaw.FracVald3ac0b3771
