import JapanTaxLaw.TransContfbca31f796Spec

namespace JapanTaxLaw.TransContfbca31f796

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfbca31f796
