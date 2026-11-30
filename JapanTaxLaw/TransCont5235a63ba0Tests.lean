import JapanTaxLaw.TransCont5235a63ba0Spec

namespace JapanTaxLaw.TransCont5235a63ba0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5235a63ba0
