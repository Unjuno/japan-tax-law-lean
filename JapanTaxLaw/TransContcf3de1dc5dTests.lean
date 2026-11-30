import JapanTaxLaw.TransContcf3de1dc5dSpec

namespace JapanTaxLaw.TransContcf3de1dc5d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcf3de1dc5d
