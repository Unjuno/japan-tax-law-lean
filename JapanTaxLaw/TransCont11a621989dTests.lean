import JapanTaxLaw.TransCont11a621989dSpec

namespace JapanTaxLaw.TransCont11a621989d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont11a621989d
