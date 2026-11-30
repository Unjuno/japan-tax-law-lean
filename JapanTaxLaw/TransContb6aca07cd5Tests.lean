import JapanTaxLaw.TransContb6aca07cd5Spec

namespace JapanTaxLaw.TransContb6aca07cd5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb6aca07cd5
