import JapanTaxLaw.TransCont0ce5bf5a45Spec

namespace JapanTaxLaw.TransCont0ce5bf5a45

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0ce5bf5a45
