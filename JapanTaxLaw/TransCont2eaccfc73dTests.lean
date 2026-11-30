import JapanTaxLaw.TransCont2eaccfc73dSpec

namespace JapanTaxLaw.TransCont2eaccfc73d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2eaccfc73d
