import JapanTaxLaw.TransCont318595c711Spec

namespace JapanTaxLaw.TransCont318595c711

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont318595c711
