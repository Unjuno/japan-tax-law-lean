import JapanTaxLaw.TransCont87702e94a3Spec

namespace JapanTaxLaw.TransCont87702e94a3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont87702e94a3
