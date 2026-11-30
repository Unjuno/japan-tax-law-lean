import JapanTaxLaw.TransCont6fbec5f8deSpec

namespace JapanTaxLaw.TransCont6fbec5f8de

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6fbec5f8de
