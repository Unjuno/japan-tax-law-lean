import JapanTaxLaw.TransConte300809d83Spec

namespace JapanTaxLaw.TransConte300809d83

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte300809d83
