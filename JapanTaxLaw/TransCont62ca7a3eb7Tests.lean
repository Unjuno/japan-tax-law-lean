import JapanTaxLaw.TransCont62ca7a3eb7Spec

namespace JapanTaxLaw.TransCont62ca7a3eb7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont62ca7a3eb7
