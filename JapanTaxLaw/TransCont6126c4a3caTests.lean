import JapanTaxLaw.TransCont6126c4a3caSpec

namespace JapanTaxLaw.TransCont6126c4a3ca

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6126c4a3ca
