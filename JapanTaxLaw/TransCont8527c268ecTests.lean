import JapanTaxLaw.TransCont8527c268ecSpec

namespace JapanTaxLaw.TransCont8527c268ec

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8527c268ec
