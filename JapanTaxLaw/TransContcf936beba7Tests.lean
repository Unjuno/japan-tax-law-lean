import JapanTaxLaw.TransContcf936beba7Spec

namespace JapanTaxLaw.TransContcf936beba7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcf936beba7
