import JapanTaxLaw.TransCont1acc896db3Spec

namespace JapanTaxLaw.TransCont1acc896db3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1acc896db3
