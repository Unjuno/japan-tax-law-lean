import JapanTaxLaw.TransContdacef642f1Spec

namespace JapanTaxLaw.TransContdacef642f1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdacef642f1
