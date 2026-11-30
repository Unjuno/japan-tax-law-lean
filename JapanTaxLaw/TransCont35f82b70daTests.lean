import JapanTaxLaw.TransCont35f82b70daSpec

namespace JapanTaxLaw.TransCont35f82b70da

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont35f82b70da
