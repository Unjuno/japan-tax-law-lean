import JapanTaxLaw.TransContb27e9a9e07Spec

namespace JapanTaxLaw.TransContb27e9a9e07

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb27e9a9e07
