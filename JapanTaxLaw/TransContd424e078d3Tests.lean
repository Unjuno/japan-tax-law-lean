import JapanTaxLaw.TransContd424e078d3Spec

namespace JapanTaxLaw.TransContd424e078d3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd424e078d3
