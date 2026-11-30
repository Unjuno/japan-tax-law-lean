import JapanTaxLaw.TransCont80125317e4Spec

namespace JapanTaxLaw.TransCont80125317e4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont80125317e4
