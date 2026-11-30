import JapanTaxLaw.TransCont8851ae4156Spec

namespace JapanTaxLaw.TransCont8851ae4156

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8851ae4156
