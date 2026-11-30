import JapanTaxLaw.TransCont61940fc56fSpec

namespace JapanTaxLaw.TransCont61940fc56f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont61940fc56f
