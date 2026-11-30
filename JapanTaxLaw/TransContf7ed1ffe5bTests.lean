import JapanTaxLaw.TransContf7ed1ffe5bSpec

namespace JapanTaxLaw.TransContf7ed1ffe5b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf7ed1ffe5b
