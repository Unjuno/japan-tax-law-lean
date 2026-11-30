import JapanTaxLaw.TransConte83d393283Spec

namespace JapanTaxLaw.TransConte83d393283

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte83d393283
