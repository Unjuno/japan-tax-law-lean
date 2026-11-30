import JapanTaxLaw.TransCont39a01cb157Spec

namespace JapanTaxLaw.TransCont39a01cb157

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont39a01cb157
