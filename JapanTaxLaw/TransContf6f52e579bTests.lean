import JapanTaxLaw.TransContf6f52e579bSpec

namespace JapanTaxLaw.TransContf6f52e579b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf6f52e579b
