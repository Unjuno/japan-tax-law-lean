import JapanTaxLaw.TransCont6db2d663c6Spec

namespace JapanTaxLaw.TransCont6db2d663c6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6db2d663c6
