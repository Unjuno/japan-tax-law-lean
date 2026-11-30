import JapanTaxLaw.TransContcbbdecda6bSpec

namespace JapanTaxLaw.TransContcbbdecda6b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcbbdecda6b
