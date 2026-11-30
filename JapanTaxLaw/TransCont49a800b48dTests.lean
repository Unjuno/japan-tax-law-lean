import JapanTaxLaw.TransCont49a800b48dSpec

namespace JapanTaxLaw.TransCont49a800b48d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont49a800b48d
