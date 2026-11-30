import JapanTaxLaw.TransCont41cd28f86dSpec

namespace JapanTaxLaw.TransCont41cd28f86d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont41cd28f86d
