import JapanTaxLaw.TransContaefe002ff6Spec

namespace JapanTaxLaw.TransContaefe002ff6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContaefe002ff6
