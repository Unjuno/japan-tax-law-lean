import JapanTaxLaw.TransCont0dec1f98c6Spec

namespace JapanTaxLaw.TransCont0dec1f98c6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0dec1f98c6
