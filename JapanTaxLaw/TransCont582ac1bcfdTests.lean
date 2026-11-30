import JapanTaxLaw.TransCont582ac1bcfdSpec

namespace JapanTaxLaw.TransCont582ac1bcfd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont582ac1bcfd
