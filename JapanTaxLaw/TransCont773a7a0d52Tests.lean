import JapanTaxLaw.TransCont773a7a0d52Spec

namespace JapanTaxLaw.TransCont773a7a0d52

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont773a7a0d52
