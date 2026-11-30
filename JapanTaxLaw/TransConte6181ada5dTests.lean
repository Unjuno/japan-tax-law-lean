import JapanTaxLaw.TransConte6181ada5dSpec

namespace JapanTaxLaw.TransConte6181ada5d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte6181ada5d
