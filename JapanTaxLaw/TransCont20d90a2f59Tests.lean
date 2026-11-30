import JapanTaxLaw.TransCont20d90a2f59Spec

namespace JapanTaxLaw.TransCont20d90a2f59

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont20d90a2f59
