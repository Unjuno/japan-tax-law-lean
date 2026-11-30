import JapanTaxLaw.TransContf0c41cc6cdSpec

namespace JapanTaxLaw.TransContf0c41cc6cd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf0c41cc6cd
