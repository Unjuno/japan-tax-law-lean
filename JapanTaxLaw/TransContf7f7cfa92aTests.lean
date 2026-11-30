import JapanTaxLaw.TransContf7f7cfa92aSpec

namespace JapanTaxLaw.TransContf7f7cfa92a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf7f7cfa92a
