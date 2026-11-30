import JapanTaxLaw.TransContf3e77bccb3Spec

namespace JapanTaxLaw.TransContf3e77bccb3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf3e77bccb3
