import JapanTaxLaw.TransCont8323242ce2Spec

namespace JapanTaxLaw.TransCont8323242ce2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8323242ce2
