import JapanTaxLaw.TransContdef0802ca6Spec

namespace JapanTaxLaw.TransContdef0802ca6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdef0802ca6
