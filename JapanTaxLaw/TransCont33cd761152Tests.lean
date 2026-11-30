import JapanTaxLaw.TransCont33cd761152Spec

namespace JapanTaxLaw.TransCont33cd761152

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont33cd761152
