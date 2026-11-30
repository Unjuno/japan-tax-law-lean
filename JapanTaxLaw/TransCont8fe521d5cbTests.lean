import JapanTaxLaw.TransCont8fe521d5cbSpec

namespace JapanTaxLaw.TransCont8fe521d5cb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8fe521d5cb
