import JapanTaxLaw.TransContb40a6649a6Spec

namespace JapanTaxLaw.TransContb40a6649a6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb40a6649a6
