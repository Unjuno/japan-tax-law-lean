import JapanTaxLaw.TransContcd004a9451Spec

namespace JapanTaxLaw.TransContcd004a9451

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcd004a9451
