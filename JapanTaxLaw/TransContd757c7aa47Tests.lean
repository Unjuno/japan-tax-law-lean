import JapanTaxLaw.TransContd757c7aa47Spec

namespace JapanTaxLaw.TransContd757c7aa47

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd757c7aa47
