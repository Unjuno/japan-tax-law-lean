import JapanTaxLaw.TransConte4a77f3b28Spec

namespace JapanTaxLaw.TransConte4a77f3b28

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte4a77f3b28
