import JapanTaxLaw.TransContc7fa26302fSpec

namespace JapanTaxLaw.TransContc7fa26302f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc7fa26302f
