import JapanTaxLaw.TransContef5527734fSpec

namespace JapanTaxLaw.TransContef5527734f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContef5527734f
