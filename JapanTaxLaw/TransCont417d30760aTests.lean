import JapanTaxLaw.TransCont417d30760aSpec

namespace JapanTaxLaw.TransCont417d30760a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont417d30760a
