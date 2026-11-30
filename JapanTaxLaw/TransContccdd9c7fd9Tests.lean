import JapanTaxLaw.TransContccdd9c7fd9Spec

namespace JapanTaxLaw.TransContccdd9c7fd9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContccdd9c7fd9
