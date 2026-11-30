import JapanTaxLaw.TransCont7c04cd73e2Spec

namespace JapanTaxLaw.TransCont7c04cd73e2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7c04cd73e2
