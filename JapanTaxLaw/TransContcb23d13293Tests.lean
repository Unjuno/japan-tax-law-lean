import JapanTaxLaw.TransContcb23d13293Spec

namespace JapanTaxLaw.TransContcb23d13293

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcb23d13293
