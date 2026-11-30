import JapanTaxLaw.TransCont9d14112440Spec

namespace JapanTaxLaw.TransCont9d14112440

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9d14112440
