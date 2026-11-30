import JapanTaxLaw.TransContc9c3e8ba24Spec

namespace JapanTaxLaw.TransContc9c3e8ba24

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc9c3e8ba24
