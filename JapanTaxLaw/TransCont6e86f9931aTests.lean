import JapanTaxLaw.TransCont6e86f9931aSpec

namespace JapanTaxLaw.TransCont6e86f9931a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6e86f9931a
