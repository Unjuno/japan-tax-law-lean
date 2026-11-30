import JapanTaxLaw.TransContc5b8e03c63Spec

namespace JapanTaxLaw.TransContc5b8e03c63

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc5b8e03c63
