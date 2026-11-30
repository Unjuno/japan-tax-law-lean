import JapanTaxLaw.TransContb3ed728285Spec

namespace JapanTaxLaw.TransContb3ed728285

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb3ed728285
