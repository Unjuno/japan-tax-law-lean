import JapanTaxLaw.TransContdab168c9e5Spec

namespace JapanTaxLaw.TransContdab168c9e5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdab168c9e5
