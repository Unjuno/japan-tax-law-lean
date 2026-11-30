import JapanTaxLaw.TransContedb22815deSpec

namespace JapanTaxLaw.TransContedb22815de

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContedb22815de
