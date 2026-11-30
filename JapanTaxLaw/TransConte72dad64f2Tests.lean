import JapanTaxLaw.TransConte72dad64f2Spec

namespace JapanTaxLaw.TransConte72dad64f2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte72dad64f2
