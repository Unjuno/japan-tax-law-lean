import JapanTaxLaw.TransConteace891570Spec

namespace JapanTaxLaw.TransConteace891570

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConteace891570
