import JapanTaxLaw.TransContea51343617Spec

namespace JapanTaxLaw.TransContea51343617

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContea51343617
