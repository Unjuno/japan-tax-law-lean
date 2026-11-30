import JapanTaxLaw.TransConte5030df674Spec

namespace JapanTaxLaw.TransConte5030df674

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte5030df674
