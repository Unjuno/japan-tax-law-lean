import JapanTaxLaw.TransCont8ff40c8153Spec

namespace JapanTaxLaw.TransCont8ff40c8153

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8ff40c8153
