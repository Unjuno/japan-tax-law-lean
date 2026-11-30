import JapanTaxLaw.TransContecfe9a154dSpec

namespace JapanTaxLaw.TransContecfe9a154d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContecfe9a154d
