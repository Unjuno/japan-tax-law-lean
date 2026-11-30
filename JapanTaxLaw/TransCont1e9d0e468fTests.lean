import JapanTaxLaw.TransCont1e9d0e468fSpec

namespace JapanTaxLaw.TransCont1e9d0e468f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1e9d0e468f
