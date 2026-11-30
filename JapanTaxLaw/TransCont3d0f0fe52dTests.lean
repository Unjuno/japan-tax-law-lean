import JapanTaxLaw.TransCont3d0f0fe52dSpec

namespace JapanTaxLaw.TransCont3d0f0fe52d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3d0f0fe52d
