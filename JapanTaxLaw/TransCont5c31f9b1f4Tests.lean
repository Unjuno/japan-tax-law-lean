import JapanTaxLaw.TransCont5c31f9b1f4Spec

namespace JapanTaxLaw.TransCont5c31f9b1f4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5c31f9b1f4
