import JapanTaxLaw.TransConte954ae8d59Spec

namespace JapanTaxLaw.TransConte954ae8d59

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte954ae8d59
