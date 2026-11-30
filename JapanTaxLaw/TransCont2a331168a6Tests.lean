import JapanTaxLaw.TransCont2a331168a6Spec

namespace JapanTaxLaw.TransCont2a331168a6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2a331168a6
