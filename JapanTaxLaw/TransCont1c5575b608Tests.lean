import JapanTaxLaw.TransCont1c5575b608Spec

namespace JapanTaxLaw.TransCont1c5575b608

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1c5575b608
