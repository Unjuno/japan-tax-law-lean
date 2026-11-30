import JapanTaxLaw.TransCont78fc117ef0Spec

namespace JapanTaxLaw.TransCont78fc117ef0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont78fc117ef0
