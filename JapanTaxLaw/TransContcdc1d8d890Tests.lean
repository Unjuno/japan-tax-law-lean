import JapanTaxLaw.TransContcdc1d8d890Spec

namespace JapanTaxLaw.TransContcdc1d8d890

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcdc1d8d890
