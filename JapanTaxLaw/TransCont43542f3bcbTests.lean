import JapanTaxLaw.TransCont43542f3bcbSpec

namespace JapanTaxLaw.TransCont43542f3bcb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont43542f3bcb
