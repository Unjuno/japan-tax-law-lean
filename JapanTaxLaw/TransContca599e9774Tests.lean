import JapanTaxLaw.TransContca599e9774Spec

namespace JapanTaxLaw.TransContca599e9774

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContca599e9774
