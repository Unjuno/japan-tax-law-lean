import JapanTaxLaw.TransConte21dce023bSpec

namespace JapanTaxLaw.TransConte21dce023b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte21dce023b
