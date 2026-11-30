import JapanTaxLaw.TransCont77e2a71f2dSpec

namespace JapanTaxLaw.TransCont77e2a71f2d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont77e2a71f2d
