import JapanTaxLaw.TransContf0339ec044Spec

namespace JapanTaxLaw.TransContf0339ec044

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf0339ec044
