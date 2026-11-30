import JapanTaxLaw.TransCont5e20db0ab0Spec

namespace JapanTaxLaw.TransCont5e20db0ab0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5e20db0ab0
