import JapanTaxLaw.TransContc9be0c2980Spec

namespace JapanTaxLaw.TransContc9be0c2980

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc9be0c2980
