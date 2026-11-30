import JapanTaxLaw.TransContdd71defd6bSpec

namespace JapanTaxLaw.TransContdd71defd6b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdd71defd6b
