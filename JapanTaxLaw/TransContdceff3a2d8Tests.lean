import JapanTaxLaw.TransContdceff3a2d8Spec

namespace JapanTaxLaw.TransContdceff3a2d8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdceff3a2d8
