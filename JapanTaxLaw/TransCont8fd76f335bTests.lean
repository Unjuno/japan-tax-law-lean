import JapanTaxLaw.TransCont8fd76f335bSpec

namespace JapanTaxLaw.TransCont8fd76f335b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8fd76f335b
