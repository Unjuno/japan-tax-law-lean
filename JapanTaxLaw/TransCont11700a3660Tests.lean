import JapanTaxLaw.TransCont11700a3660Spec

namespace JapanTaxLaw.TransCont11700a3660

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont11700a3660
