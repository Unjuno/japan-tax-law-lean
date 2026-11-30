import JapanTaxLaw.TransContf85874868eSpec

namespace JapanTaxLaw.TransContf85874868e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf85874868e
