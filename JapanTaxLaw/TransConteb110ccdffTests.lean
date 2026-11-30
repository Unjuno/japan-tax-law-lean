import JapanTaxLaw.TransConteb110ccdffSpec

namespace JapanTaxLaw.TransConteb110ccdff

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConteb110ccdff
