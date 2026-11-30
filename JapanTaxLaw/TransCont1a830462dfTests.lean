import JapanTaxLaw.TransCont1a830462dfSpec

namespace JapanTaxLaw.TransCont1a830462df

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1a830462df
