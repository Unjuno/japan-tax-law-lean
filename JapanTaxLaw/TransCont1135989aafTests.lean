import JapanTaxLaw.TransCont1135989aafSpec

namespace JapanTaxLaw.TransCont1135989aaf

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1135989aaf
