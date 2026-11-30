import JapanTaxLaw.TransCont219cf8dfd7Spec

namespace JapanTaxLaw.TransCont219cf8dfd7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont219cf8dfd7
