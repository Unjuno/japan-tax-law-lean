import JapanTaxLaw.TransCont89fcf814dfSpec

namespace JapanTaxLaw.TransCont89fcf814df

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont89fcf814df
