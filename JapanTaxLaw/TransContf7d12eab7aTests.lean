import JapanTaxLaw.TransContf7d12eab7aSpec

namespace JapanTaxLaw.TransContf7d12eab7a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf7d12eab7a
