import JapanTaxLaw.TransConte735ba4f07Spec

namespace JapanTaxLaw.TransConte735ba4f07

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte735ba4f07
