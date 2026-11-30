import JapanTaxLaw.TransConte6e2348771Spec

namespace JapanTaxLaw.TransConte6e2348771

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte6e2348771
