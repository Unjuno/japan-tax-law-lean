import JapanTaxLaw.TransConte2d9bfa596Spec

namespace JapanTaxLaw.TransConte2d9bfa596

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte2d9bfa596
