import JapanTaxLaw.TransCont907ece376dSpec

namespace JapanTaxLaw.TransCont907ece376d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont907ece376d
