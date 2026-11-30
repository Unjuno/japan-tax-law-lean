import JapanTaxLaw.TransConte462930177Spec

namespace JapanTaxLaw.TransConte462930177

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte462930177
