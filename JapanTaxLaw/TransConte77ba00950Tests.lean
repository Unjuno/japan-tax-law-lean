import JapanTaxLaw.TransConte77ba00950Spec

namespace JapanTaxLaw.TransConte77ba00950

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte77ba00950
