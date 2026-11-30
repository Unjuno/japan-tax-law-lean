import JapanTaxLaw.TransContff9ec9b4c2Spec

namespace JapanTaxLaw.TransContff9ec9b4c2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContff9ec9b4c2
