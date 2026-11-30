import JapanTaxLaw.TransCont329ccac1c2Spec

namespace JapanTaxLaw.TransCont329ccac1c2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont329ccac1c2
