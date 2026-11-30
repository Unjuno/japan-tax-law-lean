import JapanTaxLaw.TransContcf488ce62cSpec

namespace JapanTaxLaw.TransContcf488ce62c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcf488ce62c
