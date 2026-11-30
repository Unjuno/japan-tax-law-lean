import JapanTaxLaw.TransConte95593f92bSpec

namespace JapanTaxLaw.TransConte95593f92b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte95593f92b
