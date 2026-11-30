import JapanTaxLaw.TransCont10680b3589Spec

namespace JapanTaxLaw.TransCont10680b3589

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont10680b3589
