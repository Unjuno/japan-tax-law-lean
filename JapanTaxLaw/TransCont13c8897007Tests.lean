import JapanTaxLaw.TransCont13c8897007Spec

namespace JapanTaxLaw.TransCont13c8897007

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont13c8897007
