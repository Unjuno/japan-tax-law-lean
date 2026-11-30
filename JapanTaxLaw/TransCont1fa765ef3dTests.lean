import JapanTaxLaw.TransCont1fa765ef3dSpec

namespace JapanTaxLaw.TransCont1fa765ef3d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1fa765ef3d
