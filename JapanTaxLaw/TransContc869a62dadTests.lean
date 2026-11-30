import JapanTaxLaw.TransContc869a62dadSpec

namespace JapanTaxLaw.TransContc869a62dad

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc869a62dad
