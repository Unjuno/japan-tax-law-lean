import JapanTaxLaw.TransContc5475cdab7Spec

namespace JapanTaxLaw.TransContc5475cdab7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc5475cdab7
