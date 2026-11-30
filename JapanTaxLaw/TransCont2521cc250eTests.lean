import JapanTaxLaw.TransCont2521cc250eSpec

namespace JapanTaxLaw.TransCont2521cc250e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2521cc250e
