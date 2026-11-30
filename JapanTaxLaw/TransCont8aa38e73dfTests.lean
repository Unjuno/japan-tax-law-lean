import JapanTaxLaw.TransCont8aa38e73dfSpec

namespace JapanTaxLaw.TransCont8aa38e73df

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8aa38e73df
