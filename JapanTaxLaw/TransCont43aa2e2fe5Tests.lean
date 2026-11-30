import JapanTaxLaw.TransCont43aa2e2fe5Spec

namespace JapanTaxLaw.TransCont43aa2e2fe5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont43aa2e2fe5
