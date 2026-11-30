import JapanTaxLaw.TransCont2f30dd72d5Spec

namespace JapanTaxLaw.TransCont2f30dd72d5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2f30dd72d5
