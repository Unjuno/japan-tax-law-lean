import JapanTaxLaw.TransContf639b43d8bSpec

namespace JapanTaxLaw.TransContf639b43d8b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf639b43d8b
