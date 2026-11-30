import JapanTaxLaw.TransContb54350abb3Spec

namespace JapanTaxLaw.TransContb54350abb3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb54350abb3
