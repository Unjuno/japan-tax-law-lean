import JapanTaxLaw.TransContd35f99d0b8Spec

namespace JapanTaxLaw.TransContd35f99d0b8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd35f99d0b8
