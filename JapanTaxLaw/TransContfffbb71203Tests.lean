import JapanTaxLaw.TransContfffbb71203Spec

namespace JapanTaxLaw.TransContfffbb71203

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfffbb71203
