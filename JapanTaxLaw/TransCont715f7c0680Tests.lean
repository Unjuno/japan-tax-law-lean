import JapanTaxLaw.TransCont715f7c0680Spec

namespace JapanTaxLaw.TransCont715f7c0680

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont715f7c0680
