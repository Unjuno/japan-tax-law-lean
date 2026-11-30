import JapanTaxLaw.TransCont1370c7df28Spec

namespace JapanTaxLaw.TransCont1370c7df28

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1370c7df28
