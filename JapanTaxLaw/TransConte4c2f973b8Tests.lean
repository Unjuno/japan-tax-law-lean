import JapanTaxLaw.TransConte4c2f973b8Spec

namespace JapanTaxLaw.TransConte4c2f973b8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte4c2f973b8
