import JapanTaxLaw.TransContae3a02c957Spec

namespace JapanTaxLaw.TransContae3a02c957

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContae3a02c957
