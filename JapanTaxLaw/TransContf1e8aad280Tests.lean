import JapanTaxLaw.TransContf1e8aad280Spec

namespace JapanTaxLaw.TransContf1e8aad280

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf1e8aad280
