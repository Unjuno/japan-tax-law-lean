import JapanTaxLaw.TransCont61b03476f5Spec

namespace JapanTaxLaw.TransCont61b03476f5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont61b03476f5
