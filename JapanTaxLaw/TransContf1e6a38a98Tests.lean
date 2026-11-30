import JapanTaxLaw.TransContf1e6a38a98Spec

namespace JapanTaxLaw.TransContf1e6a38a98

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf1e6a38a98
