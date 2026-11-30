import JapanTaxLaw.TransContc6517292a3Spec

namespace JapanTaxLaw.TransContc6517292a3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc6517292a3
