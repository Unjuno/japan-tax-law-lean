import JapanTaxLaw.TransCont7078253c1eSpec

namespace JapanTaxLaw.TransCont7078253c1e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7078253c1e
