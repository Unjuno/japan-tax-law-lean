import JapanTaxLaw.TransContbcc3d2793bSpec

namespace JapanTaxLaw.TransContbcc3d2793b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbcc3d2793b
