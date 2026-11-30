import JapanTaxLaw.TransCont33c302e728Spec

namespace JapanTaxLaw.TransCont33c302e728

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont33c302e728
