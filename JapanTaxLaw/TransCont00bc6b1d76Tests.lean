import JapanTaxLaw.TransCont00bc6b1d76Spec

namespace JapanTaxLaw.TransCont00bc6b1d76

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont00bc6b1d76
