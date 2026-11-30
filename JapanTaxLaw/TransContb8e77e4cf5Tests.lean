import JapanTaxLaw.TransContb8e77e4cf5Spec

namespace JapanTaxLaw.TransContb8e77e4cf5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb8e77e4cf5
