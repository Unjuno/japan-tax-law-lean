import JapanTaxLaw.TransCont2b3a09b253Spec

namespace JapanTaxLaw.TransCont2b3a09b253

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2b3a09b253
