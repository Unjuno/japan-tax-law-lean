import JapanTaxLaw.TransContcdf34f91bfSpec

namespace JapanTaxLaw.TransContcdf34f91bf

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcdf34f91bf
