import JapanTaxLaw.FracVal86af3eac17Spec

namespace JapanTaxLaw.FracVal86af3eac17

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 30 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal86af3eac17
