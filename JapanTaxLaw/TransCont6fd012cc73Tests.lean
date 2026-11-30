import JapanTaxLaw.TransCont6fd012cc73Spec

namespace JapanTaxLaw.TransCont6fd012cc73

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6fd012cc73
