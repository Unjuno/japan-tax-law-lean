import JapanTaxLaw.TransCont02e83ec428Spec

namespace JapanTaxLaw.TransCont02e83ec428

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont02e83ec428
