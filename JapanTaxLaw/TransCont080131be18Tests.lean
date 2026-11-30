import JapanTaxLaw.TransCont080131be18Spec

namespace JapanTaxLaw.TransCont080131be18

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont080131be18
