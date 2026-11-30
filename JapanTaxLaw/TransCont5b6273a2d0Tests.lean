import JapanTaxLaw.TransCont5b6273a2d0Spec

namespace JapanTaxLaw.TransCont5b6273a2d0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5b6273a2d0
