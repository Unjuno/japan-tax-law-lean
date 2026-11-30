import JapanTaxLaw.TransContac4d5d4bc4Spec

namespace JapanTaxLaw.TransContac4d5d4bc4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContac4d5d4bc4
