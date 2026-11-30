import JapanTaxLaw.TransCont6436e80cf2Spec

namespace JapanTaxLaw.TransCont6436e80cf2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6436e80cf2
