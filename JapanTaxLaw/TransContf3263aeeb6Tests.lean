import JapanTaxLaw.TransContf3263aeeb6Spec

namespace JapanTaxLaw.TransContf3263aeeb6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf3263aeeb6
