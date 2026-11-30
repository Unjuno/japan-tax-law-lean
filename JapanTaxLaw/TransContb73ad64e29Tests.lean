import JapanTaxLaw.TransContb73ad64e29Spec

namespace JapanTaxLaw.TransContb73ad64e29

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb73ad64e29
