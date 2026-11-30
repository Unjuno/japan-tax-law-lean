import JapanTaxLaw.TransCont69b34d9d14Spec

namespace JapanTaxLaw.TransCont69b34d9d14

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont69b34d9d14
