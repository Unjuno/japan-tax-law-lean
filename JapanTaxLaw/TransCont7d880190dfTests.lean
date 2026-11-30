import JapanTaxLaw.TransCont7d880190dfSpec

namespace JapanTaxLaw.TransCont7d880190df

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7d880190df
