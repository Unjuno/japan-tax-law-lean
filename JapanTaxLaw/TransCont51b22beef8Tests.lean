import JapanTaxLaw.TransCont51b22beef8Spec

namespace JapanTaxLaw.TransCont51b22beef8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont51b22beef8
