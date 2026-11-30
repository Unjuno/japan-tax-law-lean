import JapanTaxLaw.TransConte1f91c44d8Spec

namespace JapanTaxLaw.TransConte1f91c44d8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte1f91c44d8
