import JapanTaxLaw.TransContee8e6fea3dSpec

namespace JapanTaxLaw.TransContee8e6fea3d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContee8e6fea3d
