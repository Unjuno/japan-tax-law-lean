import JapanTaxLaw.TransContdd6464527fSpec

namespace JapanTaxLaw.TransContdd6464527f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdd6464527f
