import JapanTaxLaw.TransCont196320433aSpec

namespace JapanTaxLaw.TransCont196320433a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont196320433a
