import JapanTaxLaw.TransContf089c5604aSpec

namespace JapanTaxLaw.TransContf089c5604a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf089c5604a
