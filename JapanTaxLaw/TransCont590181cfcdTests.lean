import JapanTaxLaw.TransCont590181cfcdSpec

namespace JapanTaxLaw.TransCont590181cfcd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont590181cfcd
