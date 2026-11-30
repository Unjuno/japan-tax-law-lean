import JapanTaxLaw.TransCont45eba7091dSpec

namespace JapanTaxLaw.TransCont45eba7091d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont45eba7091d
