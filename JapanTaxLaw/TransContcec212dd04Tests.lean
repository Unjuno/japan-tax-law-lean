import JapanTaxLaw.TransContcec212dd04Spec

namespace JapanTaxLaw.TransContcec212dd04

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcec212dd04
