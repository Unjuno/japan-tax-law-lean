import JapanTaxLaw.TransContcd9d1c3743Spec

namespace JapanTaxLaw.TransContcd9d1c3743

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcd9d1c3743
