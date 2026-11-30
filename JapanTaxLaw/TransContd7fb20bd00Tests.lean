import JapanTaxLaw.TransContd7fb20bd00Spec

namespace JapanTaxLaw.TransContd7fb20bd00

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd7fb20bd00
