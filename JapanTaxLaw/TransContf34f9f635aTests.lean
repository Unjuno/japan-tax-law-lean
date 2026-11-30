import JapanTaxLaw.TransContf34f9f635aSpec

namespace JapanTaxLaw.TransContf34f9f635a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf34f9f635a
