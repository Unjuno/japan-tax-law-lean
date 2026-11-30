import JapanTaxLaw.TransContef789cc325Spec

namespace JapanTaxLaw.TransContef789cc325

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContef789cc325
