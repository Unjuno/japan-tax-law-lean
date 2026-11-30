import JapanTaxLaw.TransCont0ae7d29b3fSpec

namespace JapanTaxLaw.TransCont0ae7d29b3f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0ae7d29b3f
