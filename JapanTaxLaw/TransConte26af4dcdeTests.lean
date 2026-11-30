import JapanTaxLaw.TransConte26af4dcdeSpec

namespace JapanTaxLaw.TransConte26af4dcde

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte26af4dcde
