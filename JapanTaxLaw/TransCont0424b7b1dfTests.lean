import JapanTaxLaw.TransCont0424b7b1dfSpec

namespace JapanTaxLaw.TransCont0424b7b1df

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0424b7b1df
