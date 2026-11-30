import JapanTaxLaw.TransCont203beac555Spec

namespace JapanTaxLaw.TransCont203beac555

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont203beac555
