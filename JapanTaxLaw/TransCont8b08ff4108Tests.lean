import JapanTaxLaw.TransCont8b08ff4108Spec

namespace JapanTaxLaw.TransCont8b08ff4108

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8b08ff4108
