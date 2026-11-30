import JapanTaxLaw.TransContac5c7c22feSpec

namespace JapanTaxLaw.TransContac5c7c22fe

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContac5c7c22fe
