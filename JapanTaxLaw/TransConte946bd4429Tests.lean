import JapanTaxLaw.TransConte946bd4429Spec

namespace JapanTaxLaw.TransConte946bd4429

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte946bd4429
