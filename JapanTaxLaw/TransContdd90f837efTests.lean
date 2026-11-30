import JapanTaxLaw.TransContdd90f837efSpec

namespace JapanTaxLaw.TransContdd90f837ef

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdd90f837ef
