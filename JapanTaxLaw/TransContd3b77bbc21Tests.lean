import JapanTaxLaw.TransContd3b77bbc21Spec

namespace JapanTaxLaw.TransContd3b77bbc21

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd3b77bbc21
