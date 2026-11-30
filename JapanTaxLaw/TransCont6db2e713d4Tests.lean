import JapanTaxLaw.TransCont6db2e713d4Spec

namespace JapanTaxLaw.TransCont6db2e713d4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6db2e713d4
