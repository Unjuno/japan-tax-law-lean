import JapanTaxLaw.TransContd2211bfafeSpec

namespace JapanTaxLaw.TransContd2211bfafe

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd2211bfafe
