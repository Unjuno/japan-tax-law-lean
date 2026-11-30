import JapanTaxLaw.TransContd9d72f9446Spec

namespace JapanTaxLaw.TransContd9d72f9446

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd9d72f9446
