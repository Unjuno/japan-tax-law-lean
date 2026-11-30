import JapanTaxLaw.TransConte9889b9524Spec

namespace JapanTaxLaw.TransConte9889b9524

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte9889b9524
