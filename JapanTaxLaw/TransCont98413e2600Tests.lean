import JapanTaxLaw.TransCont98413e2600Spec

namespace JapanTaxLaw.TransCont98413e2600

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont98413e2600
