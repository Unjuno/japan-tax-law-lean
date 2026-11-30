import JapanTaxLaw.TransContac6a9ce0efSpec

namespace JapanTaxLaw.TransContac6a9ce0ef

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContac6a9ce0ef
