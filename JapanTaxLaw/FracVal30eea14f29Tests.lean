import JapanTaxLaw.FracVal30eea14f29Spec

namespace JapanTaxLaw.FracVal30eea14f29

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 5 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracVal30eea14f29
