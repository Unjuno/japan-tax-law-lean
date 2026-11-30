import JapanTaxLaw.TransCont45361b5c7aSpec

namespace JapanTaxLaw.TransCont45361b5c7a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont45361b5c7a
