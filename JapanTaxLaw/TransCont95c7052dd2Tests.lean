import JapanTaxLaw.TransCont95c7052dd2Spec

namespace JapanTaxLaw.TransCont95c7052dd2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont95c7052dd2
