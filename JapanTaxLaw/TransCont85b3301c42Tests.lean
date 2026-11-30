import JapanTaxLaw.TransCont85b3301c42Spec

namespace JapanTaxLaw.TransCont85b3301c42

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont85b3301c42
