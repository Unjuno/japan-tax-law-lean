import JapanTaxLaw.TransContd741941895Spec

namespace JapanTaxLaw.TransContd741941895

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd741941895
