import JapanTaxLaw.TransConteb81a18540Spec

namespace JapanTaxLaw.TransConteb81a18540

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConteb81a18540
