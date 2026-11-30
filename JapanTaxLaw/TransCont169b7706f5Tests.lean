import JapanTaxLaw.TransCont169b7706f5Spec

namespace JapanTaxLaw.TransCont169b7706f5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont169b7706f5
