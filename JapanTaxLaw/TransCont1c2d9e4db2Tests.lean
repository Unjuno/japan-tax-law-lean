import JapanTaxLaw.TransCont1c2d9e4db2Spec

namespace JapanTaxLaw.TransCont1c2d9e4db2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1c2d9e4db2
