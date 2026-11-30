import JapanTaxLaw.TransContd06467f7bfSpec

namespace JapanTaxLaw.TransContd06467f7bf

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd06467f7bf
