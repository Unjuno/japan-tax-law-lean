import JapanTaxLaw.TransContc5b7f5906bSpec

namespace JapanTaxLaw.TransContc5b7f5906b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc5b7f5906b
