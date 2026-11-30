import JapanTaxLaw.TransCont9d182406feSpec

namespace JapanTaxLaw.TransCont9d182406fe

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9d182406fe
