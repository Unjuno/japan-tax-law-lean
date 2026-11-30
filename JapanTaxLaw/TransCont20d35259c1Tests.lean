import JapanTaxLaw.TransCont20d35259c1Spec

namespace JapanTaxLaw.TransCont20d35259c1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont20d35259c1
