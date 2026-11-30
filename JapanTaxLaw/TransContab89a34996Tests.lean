import JapanTaxLaw.TransContab89a34996Spec

namespace JapanTaxLaw.TransContab89a34996

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContab89a34996
