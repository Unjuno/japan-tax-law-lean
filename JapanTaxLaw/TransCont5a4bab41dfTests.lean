import JapanTaxLaw.TransCont5a4bab41dfSpec

namespace JapanTaxLaw.TransCont5a4bab41df

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5a4bab41df
