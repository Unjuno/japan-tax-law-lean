import JapanTaxLaw.TransCont60874a8e73Spec

namespace JapanTaxLaw.TransCont60874a8e73

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont60874a8e73
