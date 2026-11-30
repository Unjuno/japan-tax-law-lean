import JapanTaxLaw.TransCont02c85b4d28Spec

namespace JapanTaxLaw.TransCont02c85b4d28

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont02c85b4d28
