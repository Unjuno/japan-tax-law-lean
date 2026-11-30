import JapanTaxLaw.TransContc548bdf5afSpec

namespace JapanTaxLaw.TransContc548bdf5af

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc548bdf5af
