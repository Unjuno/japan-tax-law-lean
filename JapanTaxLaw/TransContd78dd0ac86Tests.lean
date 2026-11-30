import JapanTaxLaw.TransContd78dd0ac86Spec

namespace JapanTaxLaw.TransContd78dd0ac86

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd78dd0ac86
