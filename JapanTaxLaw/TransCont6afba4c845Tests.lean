import JapanTaxLaw.TransCont6afba4c845Spec

namespace JapanTaxLaw.TransCont6afba4c845

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6afba4c845
