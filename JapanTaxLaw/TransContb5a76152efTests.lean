import JapanTaxLaw.TransContb5a76152efSpec

namespace JapanTaxLaw.TransContb5a76152ef

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb5a76152ef
