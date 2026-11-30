import JapanTaxLaw.TransContac4cdb852cSpec

namespace JapanTaxLaw.TransContac4cdb852c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContac4cdb852c
