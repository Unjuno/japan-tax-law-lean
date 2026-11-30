import JapanTaxLaw.TransCont5d1010a5b0Spec

namespace JapanTaxLaw.TransCont5d1010a5b0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5d1010a5b0
