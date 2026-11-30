import JapanTaxLaw.TransCont7527a7cd38Spec

namespace JapanTaxLaw.TransCont7527a7cd38

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7527a7cd38
