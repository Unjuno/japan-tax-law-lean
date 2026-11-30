import JapanTaxLaw.TransCont3220a534a4Spec

namespace JapanTaxLaw.TransCont3220a534a4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3220a534a4
