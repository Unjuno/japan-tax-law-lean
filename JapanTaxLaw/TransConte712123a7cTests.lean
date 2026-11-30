import JapanTaxLaw.TransConte712123a7cSpec

namespace JapanTaxLaw.TransConte712123a7c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte712123a7c
