import JapanTaxLaw.TransContd7c6cd8f43Spec

namespace JapanTaxLaw.TransContd7c6cd8f43

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd7c6cd8f43
