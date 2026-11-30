import JapanTaxLaw.TransCont276a0b53abSpec

namespace JapanTaxLaw.TransCont276a0b53ab

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont276a0b53ab
