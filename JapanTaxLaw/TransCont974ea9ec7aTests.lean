import JapanTaxLaw.TransCont974ea9ec7aSpec

namespace JapanTaxLaw.TransCont974ea9ec7a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont974ea9ec7a
