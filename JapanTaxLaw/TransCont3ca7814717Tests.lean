import JapanTaxLaw.TransCont3ca7814717Spec

namespace JapanTaxLaw.TransCont3ca7814717

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3ca7814717
