import JapanTaxLaw.TransContdc9c967ce3Spec

namespace JapanTaxLaw.TransContdc9c967ce3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdc9c967ce3
