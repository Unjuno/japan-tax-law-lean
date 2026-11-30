import JapanTaxLaw.TransContdc5c04810fSpec

namespace JapanTaxLaw.TransContdc5c04810f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdc5c04810f
