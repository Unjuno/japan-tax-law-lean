import JapanTaxLaw.TransCont0cd1e09663Spec

namespace JapanTaxLaw.TransCont0cd1e09663

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0cd1e09663
