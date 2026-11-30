import JapanTaxLaw.TransContaf04da1833Spec

namespace JapanTaxLaw.TransContaf04da1833

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContaf04da1833
