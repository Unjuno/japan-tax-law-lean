import JapanTaxLaw.TransConted21a88b5fSpec

namespace JapanTaxLaw.TransConted21a88b5f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConted21a88b5f
