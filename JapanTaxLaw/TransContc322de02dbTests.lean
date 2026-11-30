import JapanTaxLaw.TransContc322de02dbSpec

namespace JapanTaxLaw.TransContc322de02db

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc322de02db
