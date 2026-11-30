import JapanTaxLaw.TransContbd91afec68Spec

namespace JapanTaxLaw.TransContbd91afec68

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbd91afec68
