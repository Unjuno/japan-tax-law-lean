import JapanTaxLaw.TransCont1679810b49Spec

namespace JapanTaxLaw.TransCont1679810b49

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1679810b49
