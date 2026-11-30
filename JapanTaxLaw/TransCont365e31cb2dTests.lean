import JapanTaxLaw.TransCont365e31cb2dSpec

namespace JapanTaxLaw.TransCont365e31cb2d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont365e31cb2d
