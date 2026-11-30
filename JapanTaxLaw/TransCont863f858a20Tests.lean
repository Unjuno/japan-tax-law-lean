import JapanTaxLaw.TransCont863f858a20Spec

namespace JapanTaxLaw.TransCont863f858a20

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont863f858a20
