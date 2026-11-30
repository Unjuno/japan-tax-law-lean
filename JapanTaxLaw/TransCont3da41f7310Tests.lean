import JapanTaxLaw.TransCont3da41f7310Spec

namespace JapanTaxLaw.TransCont3da41f7310

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3da41f7310
