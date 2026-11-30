import JapanTaxLaw.TransCont15e6ef0701Spec

namespace JapanTaxLaw.TransCont15e6ef0701

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont15e6ef0701
