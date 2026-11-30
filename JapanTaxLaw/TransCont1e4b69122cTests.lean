import JapanTaxLaw.TransCont1e4b69122cSpec

namespace JapanTaxLaw.TransCont1e4b69122c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1e4b69122c
