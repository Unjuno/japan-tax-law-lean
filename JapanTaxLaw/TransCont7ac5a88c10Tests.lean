import JapanTaxLaw.TransCont7ac5a88c10Spec

namespace JapanTaxLaw.TransCont7ac5a88c10

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7ac5a88c10
