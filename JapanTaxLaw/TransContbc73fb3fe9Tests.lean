import JapanTaxLaw.TransContbc73fb3fe9Spec

namespace JapanTaxLaw.TransContbc73fb3fe9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbc73fb3fe9
