import JapanTaxLaw.TransCont01578776dfSpec

namespace JapanTaxLaw.TransCont01578776df

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont01578776df
