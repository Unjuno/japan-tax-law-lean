import JapanTaxLaw.TransContfff85c8112Spec

namespace JapanTaxLaw.TransContfff85c8112

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfff85c8112
