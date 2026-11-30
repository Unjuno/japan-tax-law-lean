import JapanTaxLaw.TransContf89476d59eSpec

namespace JapanTaxLaw.TransContf89476d59e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf89476d59e
