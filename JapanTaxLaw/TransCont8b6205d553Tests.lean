import JapanTaxLaw.TransCont8b6205d553Spec

namespace JapanTaxLaw.TransCont8b6205d553

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8b6205d553
