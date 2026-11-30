import JapanTaxLaw.TransContd988ed90c6Spec

namespace JapanTaxLaw.TransContd988ed90c6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd988ed90c6
