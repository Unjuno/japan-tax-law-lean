import JapanTaxLaw.TransContb77d930e59Spec

namespace JapanTaxLaw.TransContb77d930e59

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb77d930e59
