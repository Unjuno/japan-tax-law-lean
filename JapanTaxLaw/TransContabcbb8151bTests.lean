import JapanTaxLaw.TransContabcbb8151bSpec

namespace JapanTaxLaw.TransContabcbb8151b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContabcbb8151b
