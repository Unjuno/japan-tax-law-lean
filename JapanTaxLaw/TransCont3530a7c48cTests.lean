import JapanTaxLaw.TransCont3530a7c48cSpec

namespace JapanTaxLaw.TransCont3530a7c48c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3530a7c48c
