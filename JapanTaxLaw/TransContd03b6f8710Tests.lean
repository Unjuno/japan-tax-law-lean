import JapanTaxLaw.TransContd03b6f8710Spec

namespace JapanTaxLaw.TransContd03b6f8710

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd03b6f8710
