import JapanTaxLaw.TransConte0f0f9e7eeSpec

namespace JapanTaxLaw.TransConte0f0f9e7ee

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte0f0f9e7ee
