import JapanTaxLaw.TransConte198ea5ad0Spec

namespace JapanTaxLaw.TransConte198ea5ad0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte198ea5ad0
