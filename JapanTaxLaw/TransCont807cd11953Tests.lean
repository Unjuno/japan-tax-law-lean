import JapanTaxLaw.TransCont807cd11953Spec

namespace JapanTaxLaw.TransCont807cd11953

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont807cd11953
