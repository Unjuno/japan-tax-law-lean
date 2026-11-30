import JapanTaxLaw.TransContf3d6855a64Spec

namespace JapanTaxLaw.TransContf3d6855a64

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf3d6855a64
