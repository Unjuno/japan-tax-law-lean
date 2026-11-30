import JapanTaxLaw.TransCont2e62852682Spec

namespace JapanTaxLaw.TransCont2e62852682

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2e62852682
