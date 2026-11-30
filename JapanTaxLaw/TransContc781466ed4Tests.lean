import JapanTaxLaw.TransContc781466ed4Spec

namespace JapanTaxLaw.TransContc781466ed4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc781466ed4
