import JapanTaxLaw.TransCont8843c9dd6fSpec

namespace JapanTaxLaw.TransCont8843c9dd6f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8843c9dd6f
