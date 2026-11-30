import JapanTaxLaw.TransCont7a20451ac2Spec

namespace JapanTaxLaw.TransCont7a20451ac2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7a20451ac2
