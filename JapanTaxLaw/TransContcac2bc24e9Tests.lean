import JapanTaxLaw.TransContcac2bc24e9Spec

namespace JapanTaxLaw.TransContcac2bc24e9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcac2bc24e9
