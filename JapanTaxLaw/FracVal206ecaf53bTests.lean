import JapanTaxLaw.FracVal206ecaf53bSpec

namespace JapanTaxLaw.FracVal206ecaf53b

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 30 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal206ecaf53b
