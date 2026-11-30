import JapanTaxLaw.TransConte223c42ef3Spec

namespace JapanTaxLaw.TransConte223c42ef3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte223c42ef3
