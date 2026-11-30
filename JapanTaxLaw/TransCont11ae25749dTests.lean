import JapanTaxLaw.TransCont11ae25749dSpec

namespace JapanTaxLaw.TransCont11ae25749d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont11ae25749d
