import JapanTaxLaw.TransCont670a808465Spec

namespace JapanTaxLaw.TransCont670a808465

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont670a808465
