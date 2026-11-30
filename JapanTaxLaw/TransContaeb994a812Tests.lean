import JapanTaxLaw.TransContaeb994a812Spec

namespace JapanTaxLaw.TransContaeb994a812

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContaeb994a812
