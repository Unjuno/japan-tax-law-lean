import JapanTaxLaw.TransCont0c9124bca3Spec

namespace JapanTaxLaw.TransCont0c9124bca3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0c9124bca3
