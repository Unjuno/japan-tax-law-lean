import JapanTaxLaw.TransContcaca79a21fSpec

namespace JapanTaxLaw.TransContcaca79a21f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcaca79a21f
