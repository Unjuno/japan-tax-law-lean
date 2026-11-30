import JapanTaxLaw.TransCont983ee384caSpec

namespace JapanTaxLaw.TransCont983ee384ca

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont983ee384ca
