import JapanTaxLaw.TransConte6f580b402Spec

namespace JapanTaxLaw.TransConte6f580b402

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte6f580b402
