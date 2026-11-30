import JapanTaxLaw.TransCont5bf33b2578Spec

namespace JapanTaxLaw.TransCont5bf33b2578

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5bf33b2578
