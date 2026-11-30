import JapanTaxLaw.TransContf5a1e0ae9dSpec

namespace JapanTaxLaw.TransContf5a1e0ae9d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf5a1e0ae9d
