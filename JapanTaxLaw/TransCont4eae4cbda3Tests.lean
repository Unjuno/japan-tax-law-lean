import JapanTaxLaw.TransCont4eae4cbda3Spec

namespace JapanTaxLaw.TransCont4eae4cbda3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4eae4cbda3
