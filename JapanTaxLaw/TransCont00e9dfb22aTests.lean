import JapanTaxLaw.TransCont00e9dfb22aSpec

namespace JapanTaxLaw.TransCont00e9dfb22a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont00e9dfb22a
