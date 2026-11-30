import JapanTaxLaw.TransCont4951331b97Spec

namespace JapanTaxLaw.TransCont4951331b97

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4951331b97
