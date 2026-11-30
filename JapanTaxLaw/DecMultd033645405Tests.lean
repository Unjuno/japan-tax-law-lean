import JapanTaxLaw.DecMultd033645405Spec

namespace JapanTaxLaw.DecMultd033645405

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 3 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultd033645405
