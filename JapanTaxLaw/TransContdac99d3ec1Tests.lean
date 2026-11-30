import JapanTaxLaw.TransContdac99d3ec1Spec

namespace JapanTaxLaw.TransContdac99d3ec1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdac99d3ec1
