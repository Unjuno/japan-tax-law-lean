import JapanTaxLaw.TransContf70d242401Spec

namespace JapanTaxLaw.TransContf70d242401

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf70d242401
