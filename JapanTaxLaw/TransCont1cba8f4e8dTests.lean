import JapanTaxLaw.TransCont1cba8f4e8dSpec

namespace JapanTaxLaw.TransCont1cba8f4e8d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1cba8f4e8d
