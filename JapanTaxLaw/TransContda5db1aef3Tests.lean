import JapanTaxLaw.TransContda5db1aef3Spec

namespace JapanTaxLaw.TransContda5db1aef3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContda5db1aef3
