import JapanTaxLaw.TransContbcb2f68d7eSpec

namespace JapanTaxLaw.TransContbcb2f68d7e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbcb2f68d7e
