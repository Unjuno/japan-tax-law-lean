import JapanTaxLaw.TransCont6cbdc5ef08Spec

namespace JapanTaxLaw.TransCont6cbdc5ef08

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6cbdc5ef08
