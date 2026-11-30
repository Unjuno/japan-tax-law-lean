import JapanTaxLaw.TransCont011e06fb83Spec

namespace JapanTaxLaw.TransCont011e06fb83

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont011e06fb83
