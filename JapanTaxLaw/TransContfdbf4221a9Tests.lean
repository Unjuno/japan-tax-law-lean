import JapanTaxLaw.TransContfdbf4221a9Spec

namespace JapanTaxLaw.TransContfdbf4221a9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfdbf4221a9
