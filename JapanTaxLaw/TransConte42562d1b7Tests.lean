import JapanTaxLaw.TransConte42562d1b7Spec

namespace JapanTaxLaw.TransConte42562d1b7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte42562d1b7
