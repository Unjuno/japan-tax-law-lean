import JapanTaxLaw.TransContc9b426b2edSpec

namespace JapanTaxLaw.TransContc9b426b2ed

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc9b426b2ed
