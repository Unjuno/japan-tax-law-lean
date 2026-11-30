import JapanTaxLaw.TransCont54eb9f1aa5Spec

namespace JapanTaxLaw.TransCont54eb9f1aa5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont54eb9f1aa5
