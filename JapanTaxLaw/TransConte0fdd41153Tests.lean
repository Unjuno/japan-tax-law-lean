import JapanTaxLaw.TransConte0fdd41153Spec

namespace JapanTaxLaw.TransConte0fdd41153

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte0fdd41153
