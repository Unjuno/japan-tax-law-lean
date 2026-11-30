import JapanTaxLaw.TransCont2f4fadea4bSpec

namespace JapanTaxLaw.TransCont2f4fadea4b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2f4fadea4b
