import JapanTaxLaw.TransCont2323761a6aSpec

namespace JapanTaxLaw.TransCont2323761a6a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2323761a6a
