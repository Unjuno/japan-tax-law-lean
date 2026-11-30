import JapanTaxLaw.TransConte63bd142a1Spec

namespace JapanTaxLaw.TransConte63bd142a1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte63bd142a1
