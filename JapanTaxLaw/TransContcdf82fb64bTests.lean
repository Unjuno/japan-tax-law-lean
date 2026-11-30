import JapanTaxLaw.TransContcdf82fb64bSpec

namespace JapanTaxLaw.TransContcdf82fb64b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcdf82fb64b
