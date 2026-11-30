import JapanTaxLaw.TransCont7969660b85Spec

namespace JapanTaxLaw.TransCont7969660b85

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7969660b85
