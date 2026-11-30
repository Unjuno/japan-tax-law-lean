import JapanTaxLaw.TransContaa5ac979ecSpec

namespace JapanTaxLaw.TransContaa5ac979ec

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContaa5ac979ec
