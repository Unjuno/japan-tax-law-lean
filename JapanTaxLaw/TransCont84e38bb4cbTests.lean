import JapanTaxLaw.TransCont84e38bb4cbSpec

namespace JapanTaxLaw.TransCont84e38bb4cb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont84e38bb4cb
