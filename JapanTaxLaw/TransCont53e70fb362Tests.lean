import JapanTaxLaw.TransCont53e70fb362Spec

namespace JapanTaxLaw.TransCont53e70fb362

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont53e70fb362
