import JapanTaxLaw.TransContd7d92fa6a7Spec

namespace JapanTaxLaw.TransContd7d92fa6a7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd7d92fa6a7
