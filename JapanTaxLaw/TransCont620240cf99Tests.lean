import JapanTaxLaw.TransCont620240cf99Spec

namespace JapanTaxLaw.TransCont620240cf99

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont620240cf99
