import JapanTaxLaw.TransCont3def6f2d0fSpec

namespace JapanTaxLaw.TransCont3def6f2d0f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3def6f2d0f
