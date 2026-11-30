import JapanTaxLaw.TransContd0b7dec962Spec

namespace JapanTaxLaw.TransContd0b7dec962

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd0b7dec962
