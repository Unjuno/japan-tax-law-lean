import JapanTaxLaw.TransCont747d236ff3Spec

namespace JapanTaxLaw.TransCont747d236ff3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont747d236ff3
