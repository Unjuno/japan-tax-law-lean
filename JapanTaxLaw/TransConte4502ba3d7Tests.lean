import JapanTaxLaw.TransConte4502ba3d7Spec

namespace JapanTaxLaw.TransConte4502ba3d7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte4502ba3d7
