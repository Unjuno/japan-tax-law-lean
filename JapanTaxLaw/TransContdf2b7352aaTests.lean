import JapanTaxLaw.TransContdf2b7352aaSpec

namespace JapanTaxLaw.TransContdf2b7352aa

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdf2b7352aa
