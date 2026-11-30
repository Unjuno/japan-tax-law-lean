import JapanTaxLaw.TransCont9cbf2f76abSpec

namespace JapanTaxLaw.TransCont9cbf2f76ab

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9cbf2f76ab
