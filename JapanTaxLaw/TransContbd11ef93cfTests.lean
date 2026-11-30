import JapanTaxLaw.TransContbd11ef93cfSpec

namespace JapanTaxLaw.TransContbd11ef93cf

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbd11ef93cf
