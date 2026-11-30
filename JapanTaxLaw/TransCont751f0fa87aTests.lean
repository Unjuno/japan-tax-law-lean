import JapanTaxLaw.TransCont751f0fa87aSpec

namespace JapanTaxLaw.TransCont751f0fa87a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont751f0fa87a
