import JapanTaxLaw.TransContf62e999cfbSpec

namespace JapanTaxLaw.TransContf62e999cfb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf62e999cfb
