import JapanTaxLaw.TransCont476097069aSpec

namespace JapanTaxLaw.TransCont476097069a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont476097069a
