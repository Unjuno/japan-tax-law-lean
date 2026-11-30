import JapanTaxLaw.TransContaf7f095c60Spec

namespace JapanTaxLaw.TransContaf7f095c60

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContaf7f095c60
