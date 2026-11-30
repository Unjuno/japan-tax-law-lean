import JapanTaxLaw.TransContab867a42dcSpec

namespace JapanTaxLaw.TransContab867a42dc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContab867a42dc
