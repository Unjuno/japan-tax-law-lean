import JapanTaxLaw.TransContcddf2a6268Spec

namespace JapanTaxLaw.TransContcddf2a6268

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcddf2a6268
