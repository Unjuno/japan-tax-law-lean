import JapanTaxLaw.TransContbe0b2ac203Spec

namespace JapanTaxLaw.TransContbe0b2ac203

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbe0b2ac203
