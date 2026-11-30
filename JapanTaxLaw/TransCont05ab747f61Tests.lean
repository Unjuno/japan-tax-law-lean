import JapanTaxLaw.TransCont05ab747f61Spec

namespace JapanTaxLaw.TransCont05ab747f61

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont05ab747f61
