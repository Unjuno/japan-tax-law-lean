import JapanTaxLaw.TransCont434cbe8bfeSpec

namespace JapanTaxLaw.TransCont434cbe8bfe

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont434cbe8bfe
