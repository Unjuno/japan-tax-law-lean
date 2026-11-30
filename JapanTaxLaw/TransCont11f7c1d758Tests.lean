import JapanTaxLaw.TransCont11f7c1d758Spec

namespace JapanTaxLaw.TransCont11f7c1d758

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont11f7c1d758
