import JapanTaxLaw.TransCont70276942a2Spec

namespace JapanTaxLaw.TransCont70276942a2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont70276942a2
