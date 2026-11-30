import JapanTaxLaw.TransContf3843f8d18Spec

namespace JapanTaxLaw.TransContf3843f8d18

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf3843f8d18
