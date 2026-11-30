import JapanTaxLaw.TransCont23c1fbcd6dSpec

namespace JapanTaxLaw.TransCont23c1fbcd6d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont23c1fbcd6d
