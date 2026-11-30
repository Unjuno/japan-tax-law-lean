import JapanTaxLaw.TransCont127db74286Spec

namespace JapanTaxLaw.TransCont127db74286

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont127db74286
