import JapanTaxLaw.TransConteb52742c9dSpec

namespace JapanTaxLaw.TransConteb52742c9d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConteb52742c9d
