import JapanTaxLaw.TransContb48b45dc01Spec

namespace JapanTaxLaw.TransContb48b45dc01

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb48b45dc01
