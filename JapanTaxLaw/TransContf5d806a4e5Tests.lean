import JapanTaxLaw.TransContf5d806a4e5Spec

namespace JapanTaxLaw.TransContf5d806a4e5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf5d806a4e5
