import JapanTaxLaw.TransCont79621d0a18Spec

namespace JapanTaxLaw.TransCont79621d0a18

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont79621d0a18
