import JapanTaxLaw.TransCont79dda680c4Spec

namespace JapanTaxLaw.TransCont79dda680c4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont79dda680c4
