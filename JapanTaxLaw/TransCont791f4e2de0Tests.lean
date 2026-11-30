import JapanTaxLaw.TransCont791f4e2de0Spec

namespace JapanTaxLaw.TransCont791f4e2de0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont791f4e2de0
