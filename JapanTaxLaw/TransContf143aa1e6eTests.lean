import JapanTaxLaw.TransContf143aa1e6eSpec

namespace JapanTaxLaw.TransContf143aa1e6e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf143aa1e6e
