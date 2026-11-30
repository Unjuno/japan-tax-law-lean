import JapanTaxLaw.TransContb9559c5773Spec

namespace JapanTaxLaw.TransContb9559c5773

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb9559c5773
