import JapanTaxLaw.TransContc75d11c4beSpec

namespace JapanTaxLaw.TransContc75d11c4be

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc75d11c4be
