import JapanTaxLaw.TransCont6d2dba6aa4Spec

namespace JapanTaxLaw.TransCont6d2dba6aa4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6d2dba6aa4
