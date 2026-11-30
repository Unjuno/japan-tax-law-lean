import JapanTaxLaw.TransContcceb2d421dSpec

namespace JapanTaxLaw.TransContcceb2d421d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcceb2d421d
