import JapanTaxLaw.TransContfc29c3339fSpec

namespace JapanTaxLaw.TransContfc29c3339f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfc29c3339f
