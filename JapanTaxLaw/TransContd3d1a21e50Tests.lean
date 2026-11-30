import JapanTaxLaw.TransContd3d1a21e50Spec

namespace JapanTaxLaw.TransContd3d1a21e50

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd3d1a21e50
