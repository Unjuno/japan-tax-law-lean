import JapanTaxLaw.TransCont6bc54064aeSpec

namespace JapanTaxLaw.TransCont6bc54064ae

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6bc54064ae
