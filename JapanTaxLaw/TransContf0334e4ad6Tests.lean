import JapanTaxLaw.TransContf0334e4ad6Spec

namespace JapanTaxLaw.TransContf0334e4ad6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf0334e4ad6
