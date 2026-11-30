import JapanTaxLaw.TransConteaaf28404eSpec

namespace JapanTaxLaw.TransConteaaf28404e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConteaaf28404e
