import JapanTaxLaw.TransCont7338f6bce9Spec

namespace JapanTaxLaw.TransCont7338f6bce9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7338f6bce9
