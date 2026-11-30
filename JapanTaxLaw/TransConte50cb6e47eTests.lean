import JapanTaxLaw.TransConte50cb6e47eSpec

namespace JapanTaxLaw.TransConte50cb6e47e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte50cb6e47e
