import JapanTaxLaw.TransCont667a8a9c32Spec

namespace JapanTaxLaw.TransCont667a8a9c32

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont667a8a9c32
