import JapanTaxLaw.TransContcd22a7a8fcSpec

namespace JapanTaxLaw.TransContcd22a7a8fc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcd22a7a8fc
