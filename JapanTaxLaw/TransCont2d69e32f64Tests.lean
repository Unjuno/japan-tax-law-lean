import JapanTaxLaw.TransCont2d69e32f64Spec

namespace JapanTaxLaw.TransCont2d69e32f64

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2d69e32f64
