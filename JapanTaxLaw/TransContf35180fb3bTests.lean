import JapanTaxLaw.TransContf35180fb3bSpec

namespace JapanTaxLaw.TransContf35180fb3b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf35180fb3b
