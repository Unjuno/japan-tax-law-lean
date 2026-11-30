import JapanTaxLaw.TransContd8ad78d476Spec

namespace JapanTaxLaw.TransContd8ad78d476

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd8ad78d476
