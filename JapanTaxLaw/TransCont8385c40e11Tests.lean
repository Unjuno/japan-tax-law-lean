import JapanTaxLaw.TransCont8385c40e11Spec

namespace JapanTaxLaw.TransCont8385c40e11

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8385c40e11
