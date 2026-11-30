import JapanTaxLaw.TransCont75c21e7807Spec

namespace JapanTaxLaw.TransCont75c21e7807

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont75c21e7807
