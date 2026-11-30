import JapanTaxLaw.TransCont27b984f195Spec

namespace JapanTaxLaw.TransCont27b984f195

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont27b984f195
