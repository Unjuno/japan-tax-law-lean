import JapanTaxLaw.TransContf8ae644c7fSpec

namespace JapanTaxLaw.TransContf8ae644c7f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf8ae644c7f
