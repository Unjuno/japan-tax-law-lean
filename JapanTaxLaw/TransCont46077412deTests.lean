import JapanTaxLaw.TransCont46077412deSpec

namespace JapanTaxLaw.TransCont46077412de

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont46077412de
