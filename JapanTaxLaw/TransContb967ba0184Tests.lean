import JapanTaxLaw.TransContb967ba0184Spec

namespace JapanTaxLaw.TransContb967ba0184

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb967ba0184
