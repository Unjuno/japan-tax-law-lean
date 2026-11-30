import JapanTaxLaw.TransContf9799be38bSpec

namespace JapanTaxLaw.TransContf9799be38b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf9799be38b
