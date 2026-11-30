import JapanTaxLaw.TransCont39b0245537Spec

namespace JapanTaxLaw.TransCont39b0245537

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont39b0245537
