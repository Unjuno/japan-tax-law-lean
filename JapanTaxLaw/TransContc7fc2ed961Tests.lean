import JapanTaxLaw.TransContc7fc2ed961Spec

namespace JapanTaxLaw.TransContc7fc2ed961

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc7fc2ed961
