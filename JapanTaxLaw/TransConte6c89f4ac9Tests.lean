import JapanTaxLaw.TransConte6c89f4ac9Spec

namespace JapanTaxLaw.TransConte6c89f4ac9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte6c89f4ac9
