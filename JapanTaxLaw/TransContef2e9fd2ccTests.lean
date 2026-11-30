import JapanTaxLaw.TransContef2e9fd2ccSpec

namespace JapanTaxLaw.TransContef2e9fd2cc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContef2e9fd2cc
