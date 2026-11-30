import JapanTaxLaw.TransContc07591e8dbSpec

namespace JapanTaxLaw.TransContc07591e8db

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc07591e8db
