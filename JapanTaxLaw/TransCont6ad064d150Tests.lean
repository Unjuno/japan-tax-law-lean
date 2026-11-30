import JapanTaxLaw.TransCont6ad064d150Spec

namespace JapanTaxLaw.TransCont6ad064d150

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6ad064d150
