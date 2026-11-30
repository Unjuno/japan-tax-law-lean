import JapanTaxLaw.TransConte9ca3bb095Spec

namespace JapanTaxLaw.TransConte9ca3bb095

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte9ca3bb095
