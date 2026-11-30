import JapanTaxLaw.TransCont3442aeb679Spec

namespace JapanTaxLaw.TransCont3442aeb679

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3442aeb679
