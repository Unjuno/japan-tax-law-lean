import JapanTaxLaw.TransContc64473dc54Spec

namespace JapanTaxLaw.TransContc64473dc54

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc64473dc54
