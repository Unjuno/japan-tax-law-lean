import JapanTaxLaw.TransContee80f5c381Spec

namespace JapanTaxLaw.TransContee80f5c381

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContee80f5c381
