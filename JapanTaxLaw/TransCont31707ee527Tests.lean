import JapanTaxLaw.TransCont31707ee527Spec

namespace JapanTaxLaw.TransCont31707ee527

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont31707ee527
