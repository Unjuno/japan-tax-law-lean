import JapanTaxLaw.TransCont83d30fe49aSpec

namespace JapanTaxLaw.TransCont83d30fe49a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont83d30fe49a
