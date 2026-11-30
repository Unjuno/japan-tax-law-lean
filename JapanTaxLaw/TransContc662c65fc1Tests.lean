import JapanTaxLaw.TransContc662c65fc1Spec

namespace JapanTaxLaw.TransContc662c65fc1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc662c65fc1
