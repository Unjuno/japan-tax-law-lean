import JapanTaxLaw.TransCont77891c84c1Spec

namespace JapanTaxLaw.TransCont77891c84c1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont77891c84c1
