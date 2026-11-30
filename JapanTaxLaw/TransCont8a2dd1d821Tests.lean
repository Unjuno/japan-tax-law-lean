import JapanTaxLaw.TransCont8a2dd1d821Spec

namespace JapanTaxLaw.TransCont8a2dd1d821

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8a2dd1d821
