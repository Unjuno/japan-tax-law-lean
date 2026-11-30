import JapanTaxLaw.TransContee5ce3a9ccSpec

namespace JapanTaxLaw.TransContee5ce3a9cc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContee5ce3a9cc
