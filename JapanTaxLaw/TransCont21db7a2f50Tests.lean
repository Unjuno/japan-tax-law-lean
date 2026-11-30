import JapanTaxLaw.TransCont21db7a2f50Spec

namespace JapanTaxLaw.TransCont21db7a2f50

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont21db7a2f50
