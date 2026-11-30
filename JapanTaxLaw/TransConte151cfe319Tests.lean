import JapanTaxLaw.TransConte151cfe319Spec

namespace JapanTaxLaw.TransConte151cfe319

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte151cfe319
