import JapanTaxLaw.TransCont0b35d316ecSpec

namespace JapanTaxLaw.TransCont0b35d316ec

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0b35d316ec
