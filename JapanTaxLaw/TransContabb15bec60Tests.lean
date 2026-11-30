import JapanTaxLaw.TransContabb15bec60Spec

namespace JapanTaxLaw.TransContabb15bec60

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContabb15bec60
