import JapanTaxLaw.TransCont38a34c4401Spec

namespace JapanTaxLaw.TransCont38a34c4401

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont38a34c4401
