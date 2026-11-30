import JapanTaxLaw.TransCont6b502d41ebSpec

namespace JapanTaxLaw.TransCont6b502d41eb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6b502d41eb
