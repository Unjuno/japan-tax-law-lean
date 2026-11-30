import JapanTaxLaw.TransCont522bbb8f56Spec

namespace JapanTaxLaw.TransCont522bbb8f56

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont522bbb8f56
