import JapanTaxLaw.TransContc895cae462Spec

namespace JapanTaxLaw.TransContc895cae462

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc895cae462
