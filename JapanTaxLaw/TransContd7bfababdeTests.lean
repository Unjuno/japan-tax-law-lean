import JapanTaxLaw.TransContd7bfababdeSpec

namespace JapanTaxLaw.TransContd7bfababde

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd7bfababde
