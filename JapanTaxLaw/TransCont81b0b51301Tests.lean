import JapanTaxLaw.TransCont81b0b51301Spec

namespace JapanTaxLaw.TransCont81b0b51301

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont81b0b51301
