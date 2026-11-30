import JapanTaxLaw.TransCont54811a40faSpec

namespace JapanTaxLaw.TransCont54811a40fa

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont54811a40fa
