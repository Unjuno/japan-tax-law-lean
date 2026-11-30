import JapanTaxLaw.TransCont9ab26c63d1Spec

namespace JapanTaxLaw.TransCont9ab26c63d1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9ab26c63d1
