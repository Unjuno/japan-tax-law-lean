import JapanTaxLaw.TransCont39ec036a64Spec

namespace JapanTaxLaw.TransCont39ec036a64

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont39ec036a64
