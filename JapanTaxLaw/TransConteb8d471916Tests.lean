import JapanTaxLaw.TransConteb8d471916Spec

namespace JapanTaxLaw.TransConteb8d471916

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConteb8d471916
