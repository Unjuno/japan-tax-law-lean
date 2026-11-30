import JapanTaxLaw.TransCont06d21034dfSpec

namespace JapanTaxLaw.TransCont06d21034df

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont06d21034df
