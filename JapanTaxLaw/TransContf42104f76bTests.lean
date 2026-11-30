import JapanTaxLaw.TransContf42104f76bSpec

namespace JapanTaxLaw.TransContf42104f76b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf42104f76b
