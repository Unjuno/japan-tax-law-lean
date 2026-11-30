import JapanTaxLaw.TransCont220b78da2aSpec

namespace JapanTaxLaw.TransCont220b78da2a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont220b78da2a
