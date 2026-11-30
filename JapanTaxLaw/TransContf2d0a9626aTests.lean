import JapanTaxLaw.TransContf2d0a9626aSpec

namespace JapanTaxLaw.TransContf2d0a9626a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf2d0a9626a
