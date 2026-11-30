import JapanTaxLaw.TransContd7ffa6de1cSpec

namespace JapanTaxLaw.TransContd7ffa6de1c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd7ffa6de1c
