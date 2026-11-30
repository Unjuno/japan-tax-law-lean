import JapanTaxLaw.TransCont59f3ff5ed6Spec

namespace JapanTaxLaw.TransCont59f3ff5ed6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont59f3ff5ed6
