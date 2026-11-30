import JapanTaxLaw.TransContd6d95d3c21Spec

namespace JapanTaxLaw.TransContd6d95d3c21

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd6d95d3c21
