import JapanTaxLaw.TransConted6cbb8ac2Spec

namespace JapanTaxLaw.TransConted6cbb8ac2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConted6cbb8ac2
