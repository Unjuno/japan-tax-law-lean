import JapanTaxLaw.TransCont1743c345cbSpec

namespace JapanTaxLaw.TransCont1743c345cb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1743c345cb
