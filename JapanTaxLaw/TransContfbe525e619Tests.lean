import JapanTaxLaw.TransContfbe525e619Spec

namespace JapanTaxLaw.TransContfbe525e619

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfbe525e619
