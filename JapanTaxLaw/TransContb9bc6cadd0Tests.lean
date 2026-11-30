import JapanTaxLaw.TransContb9bc6cadd0Spec

namespace JapanTaxLaw.TransContb9bc6cadd0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb9bc6cadd0
