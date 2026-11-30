import JapanTaxLaw.TransContc2f684e554Spec

namespace JapanTaxLaw.TransContc2f684e554

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc2f684e554
