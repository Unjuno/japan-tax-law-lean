import JapanTaxLaw.TransContc4ae27aa5eSpec

namespace JapanTaxLaw.TransContc4ae27aa5e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc4ae27aa5e
