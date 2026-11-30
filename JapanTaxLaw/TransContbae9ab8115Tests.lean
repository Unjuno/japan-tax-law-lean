import JapanTaxLaw.TransContbae9ab8115Spec

namespace JapanTaxLaw.TransContbae9ab8115

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbae9ab8115
