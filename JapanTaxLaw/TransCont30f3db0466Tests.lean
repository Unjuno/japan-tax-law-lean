import JapanTaxLaw.TransCont30f3db0466Spec

namespace JapanTaxLaw.TransCont30f3db0466

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont30f3db0466
