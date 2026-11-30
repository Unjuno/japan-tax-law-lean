import JapanTaxLaw.TransCont3cf118d49aSpec

namespace JapanTaxLaw.TransCont3cf118d49a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3cf118d49a
