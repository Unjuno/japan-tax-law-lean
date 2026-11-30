import JapanTaxLaw.TransCont54342a1f17Spec

namespace JapanTaxLaw.TransCont54342a1f17

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont54342a1f17
