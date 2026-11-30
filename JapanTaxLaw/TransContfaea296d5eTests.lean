import JapanTaxLaw.TransContfaea296d5eSpec

namespace JapanTaxLaw.TransContfaea296d5e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfaea296d5e
