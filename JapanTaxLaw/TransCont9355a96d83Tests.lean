import JapanTaxLaw.TransCont9355a96d83Spec

namespace JapanTaxLaw.TransCont9355a96d83

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9355a96d83
