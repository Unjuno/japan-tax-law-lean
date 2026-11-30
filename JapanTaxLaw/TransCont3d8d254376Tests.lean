import JapanTaxLaw.TransCont3d8d254376Spec

namespace JapanTaxLaw.TransCont3d8d254376

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3d8d254376
