import JapanTaxLaw.TransCont2ca46c4469Spec

namespace JapanTaxLaw.TransCont2ca46c4469

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2ca46c4469
