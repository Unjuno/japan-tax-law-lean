import JapanTaxLaw.TransCont09df443f96Spec

namespace JapanTaxLaw.TransCont09df443f96

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont09df443f96
