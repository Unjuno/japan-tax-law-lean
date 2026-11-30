import JapanTaxLaw.TransConte9d5c99cd7Spec

namespace JapanTaxLaw.TransConte9d5c99cd7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte9d5c99cd7
