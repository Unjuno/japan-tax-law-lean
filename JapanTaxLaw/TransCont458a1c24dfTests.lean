import JapanTaxLaw.TransCont458a1c24dfSpec

namespace JapanTaxLaw.TransCont458a1c24df

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont458a1c24df
