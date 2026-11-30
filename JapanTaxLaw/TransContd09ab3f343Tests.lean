import JapanTaxLaw.TransContd09ab3f343Spec

namespace JapanTaxLaw.TransContd09ab3f343

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd09ab3f343
