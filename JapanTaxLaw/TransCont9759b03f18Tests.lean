import JapanTaxLaw.TransCont9759b03f18Spec

namespace JapanTaxLaw.TransCont9759b03f18

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9759b03f18
