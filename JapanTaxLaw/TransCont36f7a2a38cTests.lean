import JapanTaxLaw.TransCont36f7a2a38cSpec

namespace JapanTaxLaw.TransCont36f7a2a38c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont36f7a2a38c
