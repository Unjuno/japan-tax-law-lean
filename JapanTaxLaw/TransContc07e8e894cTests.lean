import JapanTaxLaw.TransContc07e8e894cSpec

namespace JapanTaxLaw.TransContc07e8e894c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc07e8e894c
