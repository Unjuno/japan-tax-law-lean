import JapanTaxLaw.TransContf42cd69d8dSpec

namespace JapanTaxLaw.TransContf42cd69d8d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf42cd69d8d
