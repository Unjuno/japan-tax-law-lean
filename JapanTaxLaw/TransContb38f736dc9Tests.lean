import JapanTaxLaw.TransContb38f736dc9Spec

namespace JapanTaxLaw.TransContb38f736dc9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb38f736dc9
