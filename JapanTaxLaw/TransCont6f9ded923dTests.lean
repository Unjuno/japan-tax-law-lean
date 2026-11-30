import JapanTaxLaw.TransCont6f9ded923dSpec

namespace JapanTaxLaw.TransCont6f9ded923d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6f9ded923d
