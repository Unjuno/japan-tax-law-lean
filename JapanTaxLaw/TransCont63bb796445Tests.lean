import JapanTaxLaw.TransCont63bb796445Spec

namespace JapanTaxLaw.TransCont63bb796445

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont63bb796445
