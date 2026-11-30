import JapanTaxLaw.TransContdd6989860bSpec

namespace JapanTaxLaw.TransContdd6989860b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdd6989860b
