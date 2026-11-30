import JapanTaxLaw.TransCont2455c57b3dSpec

namespace JapanTaxLaw.TransCont2455c57b3d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2455c57b3d
