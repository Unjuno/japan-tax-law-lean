import JapanTaxLaw.TransCont3fc2f7a000Spec

namespace JapanTaxLaw.TransCont3fc2f7a000

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3fc2f7a000
