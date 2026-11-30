import JapanTaxLaw.TransCont3307c9bf68Spec

namespace JapanTaxLaw.TransCont3307c9bf68

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3307c9bf68
