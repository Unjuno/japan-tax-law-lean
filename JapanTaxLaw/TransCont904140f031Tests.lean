import JapanTaxLaw.TransCont904140f031Spec

namespace JapanTaxLaw.TransCont904140f031

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont904140f031
