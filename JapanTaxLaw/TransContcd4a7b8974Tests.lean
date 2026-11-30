import JapanTaxLaw.TransContcd4a7b8974Spec

namespace JapanTaxLaw.TransContcd4a7b8974

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcd4a7b8974
