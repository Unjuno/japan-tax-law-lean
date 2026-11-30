import JapanTaxLaw.TransContf84a9ca39fSpec

namespace JapanTaxLaw.TransContf84a9ca39f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf84a9ca39f
