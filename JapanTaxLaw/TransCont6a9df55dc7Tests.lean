import JapanTaxLaw.TransCont6a9df55dc7Spec

namespace JapanTaxLaw.TransCont6a9df55dc7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6a9df55dc7
