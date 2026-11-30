import JapanTaxLaw.TransCont3f9b19558aSpec

namespace JapanTaxLaw.TransCont3f9b19558a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3f9b19558a
