import JapanTaxLaw.TransCont7cade0bb1dSpec

namespace JapanTaxLaw.TransCont7cade0bb1d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7cade0bb1d
