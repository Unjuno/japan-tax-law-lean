import JapanTaxLaw.TransCont3f4413c4e0Spec

namespace JapanTaxLaw.TransCont3f4413c4e0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3f4413c4e0
