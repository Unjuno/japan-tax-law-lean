import JapanTaxLaw.TransCont627dc5c312Spec

namespace JapanTaxLaw.TransCont627dc5c312

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont627dc5c312
