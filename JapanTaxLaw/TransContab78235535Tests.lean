import JapanTaxLaw.TransContab78235535Spec

namespace JapanTaxLaw.TransContab78235535

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContab78235535
