import JapanTaxLaw.FracValbbe5bd4ffcSpec

namespace JapanTaxLaw.FracValbbe5bd4ffc

example : applyFraction 0 = 0 := zero_base
example : applyFraction 17 = 10 := by decide
example : specApply 17 = applyFraction 17 := agree 17

end JapanTaxLaw.FracValbbe5bd4ffc
