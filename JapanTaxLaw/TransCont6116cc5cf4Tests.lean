import JapanTaxLaw.TransCont6116cc5cf4Spec

namespace JapanTaxLaw.TransCont6116cc5cf4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6116cc5cf4
