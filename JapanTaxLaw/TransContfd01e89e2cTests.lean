import JapanTaxLaw.TransContfd01e89e2cSpec

namespace JapanTaxLaw.TransContfd01e89e2c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfd01e89e2c
