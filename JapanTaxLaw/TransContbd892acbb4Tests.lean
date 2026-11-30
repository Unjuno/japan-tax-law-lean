import JapanTaxLaw.TransContbd892acbb4Spec

namespace JapanTaxLaw.TransContbd892acbb4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbd892acbb4
