import JapanTaxLaw.TransCont7ae010edbcSpec

namespace JapanTaxLaw.TransCont7ae010edbc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7ae010edbc
