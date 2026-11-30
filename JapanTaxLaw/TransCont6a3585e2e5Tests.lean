import JapanTaxLaw.TransCont6a3585e2e5Spec

namespace JapanTaxLaw.TransCont6a3585e2e5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6a3585e2e5
