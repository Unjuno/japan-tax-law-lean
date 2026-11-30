import JapanTaxLaw.TransContb8d65575c6Spec

namespace JapanTaxLaw.TransContb8d65575c6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb8d65575c6
