import JapanTaxLaw.TransCont578c7eab12Spec

namespace JapanTaxLaw.TransCont578c7eab12

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont578c7eab12
