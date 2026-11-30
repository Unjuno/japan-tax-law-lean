import JapanTaxLaw.TransContaea143c048Spec

namespace JapanTaxLaw.TransContaea143c048

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContaea143c048
