import JapanTaxLaw.TransConte3d26df104Spec

namespace JapanTaxLaw.TransConte3d26df104

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte3d26df104
