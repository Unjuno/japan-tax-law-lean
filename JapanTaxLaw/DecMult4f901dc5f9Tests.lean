import JapanTaxLaw.DecMult4f901dc5f9Spec

namespace JapanTaxLaw.DecMult4f901dc5f9

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult4f901dc5f9
