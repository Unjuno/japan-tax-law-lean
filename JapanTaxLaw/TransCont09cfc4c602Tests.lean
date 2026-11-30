import JapanTaxLaw.TransCont09cfc4c602Spec

namespace JapanTaxLaw.TransCont09cfc4c602

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont09cfc4c602
