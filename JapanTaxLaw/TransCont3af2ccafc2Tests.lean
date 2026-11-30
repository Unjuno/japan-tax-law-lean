import JapanTaxLaw.TransCont3af2ccafc2Spec

namespace JapanTaxLaw.TransCont3af2ccafc2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3af2ccafc2
