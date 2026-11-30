import JapanTaxLaw.TransCont2fcac1b087Spec

namespace JapanTaxLaw.TransCont2fcac1b087

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2fcac1b087
