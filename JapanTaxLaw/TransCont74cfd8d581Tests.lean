import JapanTaxLaw.TransCont74cfd8d581Spec

namespace JapanTaxLaw.TransCont74cfd8d581

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont74cfd8d581
