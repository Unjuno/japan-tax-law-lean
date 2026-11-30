import JapanTaxLaw.TransContb72abe26ecSpec

namespace JapanTaxLaw.TransContb72abe26ec

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb72abe26ec
