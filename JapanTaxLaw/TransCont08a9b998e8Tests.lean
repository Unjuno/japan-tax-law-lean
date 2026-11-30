import JapanTaxLaw.TransCont08a9b998e8Spec

namespace JapanTaxLaw.TransCont08a9b998e8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont08a9b998e8
